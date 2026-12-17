-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

---@alias JourneyEncounterEpisodesScope "party"|"raid"|"open-world"
---@alias JourneyEncounterEpisodesPhase "started"|"gap"|"player-dead"|"ended"|"abandoned"
---@alias JourneyEncounterEpisodesReason "loading"|"source-ended"|"clock"|"overlap"|"encounter-mismatch"|"uncertainty"|"transport"|"duel"

---@class JourneyEncounterEpisodesContext @What an episode is bound to. Every field is a primitive, and none is trusted until `Context` has checked it.
---@field public schemaVersion number @`POLICY_SCHEMA_VERSION`.
---@field public scopeId string
---@field public guid string
---@field public sessionId string
---@field public policyVersion string @A positive whole number in decimal.
---@field public catalogRevision number
---@field public clientBuild number
---@field public encounterId number
---@field public instanceMapId number @`0` is only valid in the open world.
---@field public scope JourneyEncounterEpisodesScope
---@field public difficultyObserved boolean
---@field public difficultyId? number @Set exactly when `difficultyObserved` is.
---@field public episodeId? string @Only on a roster binding, which the roster episode owner checks.
---@field public criteria? table<string, JourneyMemoryPolicySection> @Only on a roster binding. The criteria of the memory policy.

---@class JourneyEncounterEpisodesClock @Both clocks, read together.
---@field public preciseSeconds number @`GetTimePreciseSec`.
---@field public serverSeconds number @`GetServerTime`.

---@class JourneyEncounterEpisodesPacket : JourneyEncounterEpisodesContext @One lifecycle observation of an episode.
---@field public protocol number
---@field public capability string
---@field public episodeId string
---@field public sequence number @Counts the packets of this episode from 1.
---@field public phase JourneyEncounterEpisodesPhase
---@field public startedAtServerSeconds number
---@field public observedAtServerSeconds number
---@field public elapsedSeconds number @On the precise clock, since the start.
---@field public reason? JourneyEncounterEpisodesReason @Only for `gap` and `abandoned`.
---@field public playerDeathObserved? boolean @Only for `ended` and `abandoned`.
---@field public gapObserved? boolean @Only for `ended` and `abandoned`.
---@field public encounterEndSuccess? boolean @Only for `ended`.
---@field public roster? JourneyRosterEpisodesEvidence|JourneyRosterEpisodesUnobserved @Added by the adapter to a protocol 2 terminal packet.

---@class JourneyEncounterEpisodesEpisode @The active episode. The binding fields are copied from the context right after it is created.
---@field public episodeId string
---@field public sequence number
---@field public death boolean
---@field public gap boolean
---@field public gapReason? JourneyEncounterEpisodesReason
---@field public gapSent? boolean
---@field public startedServer number
---@field public lastServer number
---@field public startedPrecise number
---@field public lastPrecise number
---@field public scopeId? string
---@field public guid? string
---@field public sessionId? string
---@field public policyVersion? string
---@field public catalogRevision? number
---@field public clientBuild? number
---@field public encounterId? number
---@field public instanceMapId? number
---@field public scope? JourneyEncounterEpisodesScope
---@field public difficultyObserved? boolean
---@field public difficultyId? number

---@alias JourneyEncounterEpisodesEmit fun(packet: JourneyEncounterEpisodesPacket, clock: JourneyEncounterEpisodesClock): boolean? @Returns `true` when the packet was accepted.

-- Uncertified encounter controls. The adapter and desktop admission are separate owners.
---@class JourneyEncounterEpisodes
local owner = {}
ns.JourneyEncounterEpisodes = owner
local PROTOCOL_VERSION, POLICY_SCHEMA_VERSION, CAPABILITY = 1, 2, "journey-encounter-v1"
local MAX_INTEGER, MAX_ID, MAX_TECHNICAL_ID = 9007199254740991, 128, 0xffffffff
---@type table<string, true>
local REASONS = { loading = true, ["source-ended"] = true, clock = true, overlap = true,
    ["encounter-mismatch"] = true, uncertainty = true, transport = true, duel = true }
-- The binding fields, which every packet repeats.
local FIELDS = { "scopeId", "guid", "sessionId", "policyVersion", "catalogRevision", "clientBuild",
    "encounterId", "instanceMapId", "scope", "difficultyObserved", "difficultyId" }

local Known = ns.validate.IsKnown
local GetNumber = ns.validate.GetNumber

---@guard value is number
---@param value any
---@return boolean @`true` for a readable number from 0 to `MAX_INTEGER`.
local function Number(value)
    return GetNumber(value, 0, MAX_INTEGER) ~= nil
end

---@guard value is number
---@param value any
---@param minimum number
---@param maximum number
---@return boolean @`true` for a readable whole number in the range.
local function Integer(value, minimum, maximum)
    return Number(value) and value == floor(value) and value >= minimum and value <= maximum
end

---@guard value is string
---@param value any
---@return boolean @`true` for a readable identifier of at most `MAX_ID` characters.
local function Opaque(value)
    return Known(value) and type(value) == "string" and #value <= MAX_ID
        and value:match("^[A-Za-z0-9][A-Za-z0-9:_.%-]*$") ~= nil
end

---@guard value is JourneyEncounterEpisodesContext
---@param value? JourneyEncounterEpisodesContext @Untrusted.
---@return boolean valid
local function Context(value)
    if not Known(value) or type(value) ~= "table" or not Known(value.schemaVersion) or value.schemaVersion ~= POLICY_SCHEMA_VERSION
        or not Opaque(value.scopeId) or not Opaque(value.guid) or not Opaque(value.sessionId)
        or not Known(value.policyVersion) or type(value.policyVersion) ~= "string"
        or #value.policyVersion > 16 or not value.policyVersion:match("^[1-9]%d*$")
        or not Integer(value.catalogRevision, 1, MAX_TECHNICAL_ID)
        or not Integer(value.clientBuild, 1, MAX_TECHNICAL_ID)
        or not Integer(value.encounterId, 1, MAX_TECHNICAL_ID)
        or not Known(value.scope) or (value.scope ~= "party" and value.scope ~= "raid" and value.scope ~= "open-world")
        or not Integer(value.instanceMapId, value.scope == "open-world" and 0 or 1, MAX_TECHNICAL_ID)
        or not Known(value.difficultyObserved) or type(value.difficultyObserved) ~= "boolean" then
        return false
    end
    if value.difficultyObserved then
        return Integer(value.difficultyId, 0, MAX_TECHNICAL_ID)
    end
    return Known(value.difficultyId) and value.difficultyId == nil
end

-- Other bounded encounter detectors share the same primitive binding contract.
---@param value? JourneyEncounterEpisodesContext @Untrusted. A packet is one too.
---@return JourneyEncounterEpisodesContext? copy @Only the binding fields. Nil when the context is not valid.
function owner.CopyContext(value)
    if not Context(value) then
        return nil
    end
    local copy = { schemaVersion = POLICY_SCHEMA_VERSION }
    for _, field in ipairs(FIELDS) do
        copy[field] = value[field]
    end
    return copy
end

---@guard value is JourneyEncounterEpisodesClock
---@param value? JourneyEncounterEpisodesClock @Untrusted.
---@return boolean valid
local function Clock(value)
    return Known(value) and type(value) == "table" and Number(value.preciseSeconds)
        and Integer(value.serverSeconds, 1, MAX_INTEGER)
end

---@param value? string @Untrusted.
---@return JourneyEncounterEpisodesReason reason @`"uncertainty"` for anything that is not a known reason.
local function Reason(value)
    return Known(value) and type(value) == "string" and REASONS[value] and value or "uncertainty"
end

---@param value? number
---@return boolean
function owner.SupportsProtocol(value)
    return value == 1 or value == 2
end

-- One active episode, copied primitive bindings, and at most one death and one gap control.
-- No API calls, polling, consent bypass, transport, durable writes or protocol advertisement.
---@param emit JourneyEncounterEpisodesEmit @Called inside `pcall`. Anything but `true` ends the episode.
---@param protocol? number @`1` or `2`. Defaults to `PROTOCOL_VERSION`.
---@return JourneyEncounterEpisodesEngine
function owner.New(emit, protocol)
    assert(type(emit) == "function", "encounter observation sink required")
    protocol = protocol or PROTOCOL_VERSION
    assert(protocol == 1 or protocol == 2, "unsupported encounter protocol")
    -- `current` is nil between episodes. The local functions below only run while there is one.
    ---@class JourneyEncounterEpisodesEngine
    local engine, current, counter = {}, nil, 0 ---@type JourneyEncounterEpisodesEngine, JourneyEncounterEpisodesEpisode, number

    ---@param phase JourneyEncounterEpisodesPhase
    ---@param reason? JourneyEncounterEpisodesReason
    ---@param success? boolean
    ---@return boolean accepted @`false` also ends the episode.
    local function Send(phase, reason, success)
        local active = current
        active.sequence = active.sequence + 1
        local packet = { protocol = protocol, capability = protocol == 2 and "journey-encounter-v2" or CAPABILITY, schemaVersion = POLICY_SCHEMA_VERSION,
            episodeId = active.episodeId, sequence = active.sequence, phase = phase,
            startedAtServerSeconds = active.startedServer, observedAtServerSeconds = active.lastServer,
            elapsedSeconds = active.lastPrecise - active.startedPrecise }
        for _, field in ipairs(FIELDS) do
            packet[field] = active[field]
        end
        if phase == "gap" or phase == "abandoned" then
            packet.reason = reason
        end
        if phase == "ended" or phase == "abandoned" then
            packet.playerDeathObserved, packet.gapObserved = active.death, active.gap
        end
        if phase == "ended" then
            packet.encounterEndSuccess = success
        end
        if emit(packet, { preciseSeconds = active.lastPrecise, serverSeconds = active.lastServer }) ~= true then
            current = nil ---@type JourneyEncounterEpisodesEpisode
            return false
        end
        return true
    end

    --- Only the first gap of an episode is kept.
    ---@param reason? string @Untrusted.
    local function MarkGap(reason)
        if not current.gap then
            current.gap, current.gapReason = true, Reason(reason)
        end
    end

    --- Moves the episode's clocks forward, and sends the gap packet once a readable clock exists for it.
    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean advanced
    local function Advance(clock)
        if not Clock(clock) or clock.preciseSeconds < current.lastPrecise or clock.serverSeconds < current.lastServer then
            -- Defer the gap observation until a readable nonregressing clock exists; never invent its event time.
            MarkGap("clock")
            return false
        end
        current.lastPrecise, current.lastServer = clock.preciseSeconds, clock.serverSeconds
        if current.gap and not current.gapSent then
            current.gapSent = true
            return Send("gap", current.gapReason)
        end
        return true
    end

    ---@return boolean
    function engine.IsActive()
        return current ~= nil
    end

    --- Drops the episode without a packet.
    function engine.Cancel()
        current = nil ---@type JourneyEncounterEpisodesEpisode
    end

    ---@param value? number
    ---@return boolean changed @Only between episodes, and only to `1` or `2`.
    function engine.SetProtocol(value)
        if current or (value ~= 1 and value ~= 2) then return false end
        protocol = value
        return true
    end

    ---@param reason? string @Untrusted.
    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean
    function engine.Gap(reason, clock)
        if not current then
            return false
        end
        MarkGap(reason)
        return Advance(clock)
    end

    ---@param reason? string @Untrusted.
    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean accepted
    function engine.Abandon(reason, clock)
        if not current then
            return false
        end
        reason = Reason(reason)
        MarkGap(reason)
        if not Advance(clock) then
            return false
        end
        local accepted = Send("abandoned", reason)
        current = nil ---@type JourneyEncounterEpisodesEpisode
        return accepted
    end

    ---@param context? JourneyEncounterEpisodesContext @Untrusted.
    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean started @Also `true` for a repeat of the start that is already active.
    function engine.Begin(context, clock)
        if not Context(context) or not Clock(clock) or counter >= MAX_INTEGER then
            if current then
                engine.Gap("uncertainty", clock)
            end
            return false
        end
        if current then
            local duplicate = clock.preciseSeconds == current.startedPrecise and clock.serverSeconds == current.startedServer
            for _, field in ipairs(FIELDS) do
                duplicate = duplicate and context[field] == current[field]
            end
            if duplicate then
                return true
            end
            if not engine.Abandon("overlap", clock) then
                return false
            end
        end
        local episodeId = context.sessionId .. ":encounter:" .. format("%.0f", counter + 1)
        if #episodeId > MAX_ID then
            return false
        end
        counter = counter + 1
        current = { episodeId = episodeId, sequence = 0, death = false, gap = false,
            startedServer = clock.serverSeconds, lastServer = clock.serverSeconds,
            startedPrecise = clock.preciseSeconds, lastPrecise = clock.preciseSeconds }
        for _, field in ipairs(FIELDS) do
            current[field] = context[field]
        end
        return Send("started")
    end

    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean
    function engine.PlayerDead(clock)
        if not current or not Advance(clock) then
            return false
        end
        if current.death then
            return true
        end
        current.death = true
        return Send("player-dead")
    end

    ---@param encounterId? number @Untrusted.
    ---@param success? boolean @Untrusted.
    ---@param clock? JourneyEncounterEpisodesClock @Untrusted.
    ---@return boolean accepted
    function engine.End(encounterId, success, clock)
        if not current then
            return false
        end
        if not Integer(encounterId, 1, MAX_TECHNICAL_ID) or encounterId ~= current.encounterId then
            return engine.Gap("encounter-mismatch", clock)
        end
        if not Known(success) or type(success) ~= "boolean" then
            return engine.Gap("uncertainty", clock)
        end
        if not Advance(clock) then
            return false
        end
        local accepted = Send("ended", nil, success)
        current = nil ---@type JourneyEncounterEpisodesEpisode
        return accepted
    end
    return engine
end
