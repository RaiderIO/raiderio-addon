-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

---@alias JourneyMemoryObservationClock JourneyEncounterEpisodesClock @One reading of both clocks, taken together: precise local seconds and whole server seconds.

---@class JourneyMemoryObservationContext @What an attempt belongs to. A packet that carries the same fields matches it.
---@field public scopeId string @A 36 character lowercase identifier.
---@field public guid string @The player GUID.
---@field public sessionId string
---@field public policyVersion string @A positive integer as a string.
---@field public catalogRevision number
---@field public clientBuild? number @Nothing when the build could not be read, which `Context` refuses.
---@field [string] string|number @The fields above, read by name from `FIELDS`.

---@class JourneyMemoryObservationEncounter : JourneyMemoryObservationContext @An encounter packet offered to an attempt.
---@field public protocol number
---@field public observedAtServerSeconds number
---@field public startedAtServerSeconds number

---@alias JourneyMemoryObservationPhase "opened"|"encounter"|"closed"
---@alias JourneyMemoryObservationStatus "clean"|"interrupted"

---@class JourneyMemoryObservationPacket @What the observer emits for each step of an attempt.
---@field public capability string
---@field public protocol number
---@field public schemaVersion number
---@field public family string
---@field public nativeEpochId string
---@field public producerRevision string
---@field public sequence number
---@field public phase JourneyMemoryObservationPhase
---@field public startedAtServerSeconds number
---@field public observedAtServerSeconds number
---@field public elapsedSeconds number
---@field public encounter? JourneyMemoryObservationEncounter @Only when the phase is "encounter".
---@field public status? JourneyMemoryObservationStatus @Only when the phase is "closed".
---@field public reason? string @Only when the phase is "closed".
---@field [string] string|number @The context fields, copied by name from `FIELDS`.

---@class JourneyMemoryObservationAttempt @The attempt being observed.
---@field public context table<string, string|number> @The `FIELDS` of the context the attempt began with.
---@field public id string
---@field public start JourneyMemoryObservationClock
---@field public last JourneyMemoryObservationClock @The last trusted reading.
---@field public sequence number @The number of packets emitted so far.

---@class JourneyMemoryObservationEngine @Observes one attempt at a time.
---@field public IsActive fun(): boolean
---@field public Cancel fun() @Drops the attempt without a packet.
---@field public Matches fun(context?: JourneyMemoryObservationContext): boolean
---@field public Observe fun(clock?: JourneyMemoryObservationClock): boolean
---@field public Begin fun(context?: JourneyMemoryObservationContext, clock?: JourneyMemoryObservationClock): boolean
---@field public Encounter fun(packet?: JourneyMemoryObservationEncounter, clock?: JourneyMemoryObservationClock): boolean
---@field public Close fun(status: JourneyMemoryObservationStatus, reason: string, clock?: JourneyMemoryObservationClock): boolean

---@alias JourneyMemoryObservationEmit fun(packet: JourneyMemoryObservationPacket): boolean? @Returns `true` when the packet was accepted.

-- Native attempt observer state only. These clocks are unresolved observations, never UTC coverage.
---@class JourneyMemoryObservation
local owner = {}
ns.JourneyMemoryObservation = owner

local UINT32_MAX, MAX_SAFE_INTEGER = 0xffffffff, 9007199254740991
local PRODUCER_REVISION = "native-attempt-1"
local FIELDS = { "scopeId", "guid", "sessionId", "policyVersion", "catalogRevision", "clientBuild" }
local counter = 0
local CLEAN_REASONS = { ["idle-boundary"] = true, logout = true } ---@type table<string, true>
local INTERRUPTION_REASONS = { clock = true, loading = true, duel = true, ["consent-ended"] = true, ---@type table<string, true>
    ["source-ended"] = true, transport = true, unsupported = true, uncertainty = true }

local GetNumber = ns.validate.GetNumber

---@param value any @Untrusted.
---@return boolean @`true` for a readable, non-negative number that an integer can hold exactly.
---@guard value is number
local function Number(value)
    return GetNumber(value, 0, MAX_SAFE_INTEGER) ~= nil
end

---@param clock? JourneyMemoryObservationClock @Untrusted.
---@return boolean @`true` when both clocks are readable and the server clock is a whole second.
---@guard clock is JourneyMemoryObservationClock
local function Clock(clock)
    return type(clock) == "table" and Number(clock.preciseSeconds) and Number(clock.serverSeconds)
        and clock.serverSeconds >= 1 and clock.serverSeconds == floor(clock.serverSeconds)
end

---@param value any @Untrusted.
---@return boolean @`true` for an identifier of at most 128 characters.
local function Opaque(value)
    return type(value) == "string" and #value <= 128 and value:match("^[A-Za-z0-9][A-Za-z0-9:_.%-]*$") ~= nil
end

---@param context? JourneyMemoryObservationContext @Untrusted.
---@return boolean @`true` when every field has its expected shape.
---@guard context is JourneyMemoryObservationContext
local function Context(context)
    if type(context) ~= "table" or not Opaque(context.sessionId) or not Opaque(context.policyVersion)
        or not context.policyVersion:match("^[1-9]%d*$") or #context.policyVersion > 16
        or type(context.scopeId) ~= "string" or #context.scopeId ~= 36 or not context.scopeId:match("^[0-9a-f%-]+$")
        or type(context.guid) ~= "string" or not context.guid:match("^Player%-[1-9]%d*%-[0-9A-F]+$") then return false end
    for _, key in ipairs({ "catalogRevision", "clientBuild" }) do
        if not Number(context[key]) or context[key] < 1 or context[key] > UINT32_MAX
            or context[key] ~= floor(context[key]) then return false end
    end
    return true
end

--- Creates an observer of one attempt at a time. Every packet it produces goes to `emit`; a packet that is
--- not accepted ends the attempt.
---@param emit JourneyMemoryObservationEmit
---@return JourneyMemoryObservationEngine
function owner.New(emit)
    ---@class JourneyMemoryObservationEngine
    local engine, active = {}, nil ---@type JourneyMemoryObservationEngine, JourneyMemoryObservationAttempt?

    ---@param phase JourneyMemoryObservationPhase
    ---@param encounter? JourneyMemoryObservationEncounter
    ---@param status? JourneyMemoryObservationStatus
    ---@param reason? string
    ---@return boolean accepted
    local function Send(phase, encounter, status, reason)
        if not active or active.sequence >= UINT32_MAX then active = nil; return false end
        active.sequence = active.sequence + 1
        ---@type JourneyMemoryObservationPacket
        local packet = { capability = "journey-memory-observation-native-v1", protocol = 1, schemaVersion = 2,
            family = "attempt", nativeEpochId = active.id, producerRevision = PRODUCER_REVISION,
            sequence = active.sequence, phase = phase, startedAtServerSeconds = active.start.serverSeconds,
            observedAtServerSeconds = active.last.serverSeconds,
            elapsedSeconds = active.last.preciseSeconds - active.start.preciseSeconds }
        for _, key in ipairs(FIELDS) do packet[key] = active.context[key] end
        if phase == "encounter" then packet.encounter = encounter end
        if phase == "closed" then packet.status, packet.reason = status, reason end
        local accepted = emit(packet)
        if phase == "closed" or accepted ~= true then active = nil end
        return accepted == true
    end

    ---@return boolean
    function engine.IsActive() return active ~= nil end

    function engine.Cancel() active = nil end

    ---@param context? JourneyMemoryObservationContext @Untrusted.
    ---@return boolean @`true` when the context is valid and is the one the attempt began with.
    function engine.Matches(context)
        if not active or not Context(context) then return false end
        for _, key in ipairs(FIELDS) do if active.context[key] ~= context[key] then return false end end
        return true
    end

    --- Takes a later clock reading as the attempt's last trusted one.
    ---@param clock? JourneyMemoryObservationClock @Untrusted.
    ---@return boolean @`false` when the reading is unreadable, goes backwards, or the two clocks drifted apart by over a second.
    function engine.Observe(clock)
        if not active or not Clock(clock) or clock.preciseSeconds < active.last.preciseSeconds
            or clock.serverSeconds < active.last.serverSeconds
            or abs((clock.serverSeconds - active.start.serverSeconds)
                - (clock.preciseSeconds - active.start.preciseSeconds)) > 1 then return false end
        active.last = { preciseSeconds = clock.preciseSeconds, serverSeconds = clock.serverSeconds }
        return true
    end

    --- Starts an attempt and emits its "opened" packet.
    ---@param context? JourneyMemoryObservationContext @Untrusted.
    ---@param clock? JourneyMemoryObservationClock @Untrusted.
    ---@return boolean accepted
    function engine.Begin(context, clock)
        if active or counter >= UINT32_MAX or not Context(context) or not Clock(clock) then return false end
        counter = counter + 1
        local id = context.sessionId .. ":attempt:" .. counter
        if not Opaque(id) then return false end
        active = { context = {}, id = id, start = { preciseSeconds = clock.preciseSeconds, serverSeconds = clock.serverSeconds },
            last = { preciseSeconds = clock.preciseSeconds, serverSeconds = clock.serverSeconds }, sequence = 0 }
        for _, key in ipairs(FIELDS) do active.context[key] = context[key] end
        return Send("opened")
    end

    --- Emits an encounter packet that belongs to the attempt.
    ---@param packet? JourneyMemoryObservationEncounter @Untrusted.
    ---@param clock? JourneyMemoryObservationClock @Untrusted.
    ---@return boolean accepted
    function engine.Encounter(packet, clock)
        if not active or type(packet) ~= "table" or packet.protocol ~= 2 or not engine.Matches(packet)
            or not engine.Observe(clock) or packet.observedAtServerSeconds ~= active.last.serverSeconds
            or packet.startedAtServerSeconds < active.start.serverSeconds then return false end
        return Send("encounter", packet)
    end

    --- Ends the attempt and emits its "closed" packet.
    ---@param status JourneyMemoryObservationStatus
    ---@param reason string @One of `CLEAN_REASONS` or `INTERRUPTION_REASONS`, matching the status.
    ---@param clock? JourneyMemoryObservationClock @Untrusted.
    ---@return boolean accepted
    function engine.Close(status, reason, clock)
        if not active or status ~= "clean" and status ~= "interrupted"
            or not (status == "clean" and CLEAN_REASONS[reason] or status == "interrupted" and INTERRUPTION_REASONS[reason]) then return false end
        if status == "clean" and not Clock(clock) then status, reason = "interrupted", "clock" end
        -- Unreadable/regressing clocks retain the last trusted observation, never a fabricated endpoint.
        if clock and not engine.Observe(clock) then status, reason = "interrupted", "clock" end
        return Send("closed", nil, status, reason)
    end

    return engine
end
