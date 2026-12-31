-- dependencies: safety, coreutil, validate, module, util

local ns = select(2, ...) ---@class ns @The addon namespace.
local util = ns:GetModule("Util") ---@type UtilModule

---@alias JourneyCloseCallEpisodesPhase "active"|"settling"|"settled"|"cancelled"

---@class JourneyCloseCallEpisodesUnobserved @Stands for something that was not observed.
---@field public observed false

---@class JourneyCloseCallEpisodesClockPair @The start of a wall-clock second, bracketed by two reads of the monotonic clock.
---@field public observed boolean @`false` when the clocks were unreadable. The other fields are then absent.
---@field public serverSecondStartMs? number @Server pairs only.
---@field public clientUnixSecondStartMs? number @Client pairs only.
---@field public source? string @Client pairs only: `"global-time"`.
---@field public monotonicBeforeMs? number
---@field public monotonicAfterMs? number

---@class JourneyCloseCallEpisodesInterval @The range the offset between a wall clock and the monotonic clock can be in.
---@field public lower number
---@field public upper number

---@class JourneyCloseCallEpisodesStamp @When something was observed. A cancellation may have no more than this.
---@field public observedAt number @Server time.
---@field public precise? number @`GetTimePreciseSec`.
---@field public clockPair? JourneyCloseCallEpisodesClockPair @Protocol 2.
---@field public clientClockPair? JourneyCloseCallEpisodesClockPair @Protocol 2.
---@field public combatActive? boolean
---@field public encounterActive? boolean

---@class JourneyCloseCallEpisodesSample : JourneyCloseCallEpisodesStamp @One guarded reading of the player. The adapter supplies it with unreadable values left out, so nothing in it is trusted until `ValidSample` has checked it.
---@field public precise number
---@field public combatActive boolean
---@field public encounterActive boolean
---@field public playerAlive boolean
---@field public eligible boolean @Whether the beacon may observe combat, which it may not during a duel.
---@field public sourceValid boolean @Whether the journal still allows the episode's source.

---@class JourneyCloseCallEpisodesTrusted @The last sample with usable clocks.
---@field public ordinal number
---@field public precise number
---@field public observedAt number

---@class JourneyCloseCallEpisodesProof @The quiet sample that armed the engine.
---@field public precise number
---@field public observedAt number

---@class JourneyCloseCallEpisodesCounts @How many samples of a window had each property.
---@field public combatActive number
---@field public encounterActive number
---@field public notAlive number
---@field public invalidRead number

---@class JourneyCloseCallEpisodesWindow @A run of samples. A guard segment and its settlement are windows with the fields that apply to them.
---@field public firstSampleOrdinal number
---@field public lastSampleOrdinal number
---@field public sampleCount number
---@field public firstMonotonicMs number
---@field public lastMonotonicMs number
---@field public maxObservedGapMs number
---@field public counts JourneyCloseCallEpisodesCounts
---@field public firstServerSeconds? number @Not in a settlement.
---@field public lastServerSeconds? number @Not in a settlement.
---@field public previousBoundarySampleOrdinal? number @Guard segments only: the last sample before this window.
---@field public previousBoundaryMonotonicMs? number @Guard segments only.
---@field public firstActual? number @The unrounded first clock. Removed before the window is sent.
---@field public lastActual? number @The unrounded last clock. Removed before the window is sent.
---@field public observed? true @Set on a window that is sent.
---@field public transitionSequence? number @Guard segments only: the sequence of the packet that carries it.
---@field public faults? string[] @Guard segments only. `EmptyArray` when there are none.
---@field public settlement? JourneyCloseCallEpisodesWindow|JourneyCloseCallEpisodesUnobserved @Guard segments only: the quiet samples at its end.
---@field public durationLowerBoundMs? number @Settlements only.

---@class JourneyCloseCallEpisodesUnobservedSegment : JourneyCloseCallEpisodesUnobserved @Sent when the samples of a transition could not be summarized.
---@field public transitionSequence number

---@class JourneyCloseCallEpisodesContext @What the journal binds an episode to. Untrusted.
---@field public schemaVersion number
---@field public scopeId string
---@field public guid string
---@field public sessionId string
---@field public policyVersion string
---@field public catalogRevision number
---@field public clientBuild? number @Protocol 2.
---@field public criteria table<string, JourneyMemoryPolicySection> @The criteria of the memory policy, of which `closeCall` is read.

---@class JourneyCloseCallEpisodesEpisode @The current episode. It stays after it has ended, with a terminal phase.
---@field public scopeId string
---@field public guid string
---@field public sessionId string
---@field public clientBuild? number
---@field public episodeId string
---@field public policyVersion string
---@field public catalogRevision number
---@field public startedAt number @Server time.
---@field public lastAt number @Server time of the last sample.
---@field public lastPrecise number
---@field public settleSeconds number @How long it must stay quiet to settle.
---@field public maximumGap number @The longest allowed time between samples, in seconds.
---@field public phase JourneyCloseCallEpisodesPhase
---@field public sequence number
---@field public combatActive boolean
---@field public encounterActive boolean
---@field public quietSince? number @Server time. Only while settling.
---@field public quietPrecise? number @Only while settling.

---@class JourneyCloseCallEpisodesPacket @One lifecycle observation of an episode.
---@field public protocol number
---@field public capability string
---@field public schemaVersion number
---@field public scopeId string
---@field public guid string
---@field public sessionId string
---@field public episodeId string
---@field public sequence number @Counts the packets of this episode from 1.
---@field public catalogRevision number
---@field public policyVersion string
---@field public episodeStartedAt number
---@field public observedAt number
---@field public phase JourneyCloseCallEpisodesPhase
---@field public producerRevision? string @Protocol 2.
---@field public clientBuild? number @Protocol 2.
---@field public clockPair? JourneyCloseCallEpisodesClockPair @Protocol 2.
---@field public clientClockPair? JourneyCloseCallEpisodesClockPair @Protocol 2.
---@field public guardSegment? JourneyCloseCallEpisodesWindow|JourneyCloseCallEpisodesUnobservedSegment @Protocol 2.
---@field public reason? string @Only for `cancelled`.
---@field public combatActive? boolean @Not for `cancelled`.
---@field public encounterActive? boolean @Not for `cancelled`.
---@field public playerAlive? true @Not for `cancelled`.
---@field public quietSince? number @Only for `settling` and `settled`.
---@field public settledAt? number @Only for `settled`.
---@field public quietDurationSeconds? number @Only for `settled`.

---@alias JourneyCloseCallEpisodesEmit fun(packet: JourneyCloseCallEpisodesPacket): boolean? @Returns `true` when the packet was accepted.

-- Bounded lifecycle observations only. Damage qualification belongs to the desktop's disk-log evidence owner.
---@class JourneyCloseCallEpisodes
local owner = {}
ns.JourneyCloseCallEpisodes = owner
owner.EmptyArray = {} ---@type string[] @The one empty list the JSON encoder writes as `[]`.
local MAX_TRANSITIONS = 256
local MAX_EPISODE_ID_LENGTH = 128
local MAX_COUNTER = 9007199254740991
local MAX_SAMPLE_ORDINAL = 0xffffffff
local PRODUCER_REVISION = "native-close-call-3"
local CLOCK_ENDPOINT_QUANTIZATION_MS = 1

---@type table<string, true>
local CANCEL_REASONS = { death = true, duel = true, uncertainty = true, ["coverage-gap"] = true, ["source-ended"] = true, clock = true, transport = true }

local Known = ns.validate.IsKnown
local GetNumber = ns.validate.GetNumber

---@guard value is number
---@param value any
---@return boolean @`true` for a readable number from 0 to `MAX_COUNTER`.
local function Number(value)
    return GetNumber(value, 0, MAX_COUNTER) ~= nil
end

---@guard value is boolean
---@param value any
---@return boolean
local function Boolean(value)
    return Known(value) and type(value) == "boolean"
end

---@guard value is string
---@param value any
---@return boolean @`true` for a readable string of 1 to `MAX_EPISODE_ID_LENGTH` characters.
local function String(value)
    return Known(value) and type(value) == "string" and #value > 0 and #value <= MAX_EPISODE_ID_LENGTH
end

-- The game adapter supplies guarded readings and a consent-admitted, cloned policy snapshot.
-- This engine has no transport, timer, health poll, SavedVariables, award or capability advertisement.
---@param emit JourneyCloseCallEpisodesEmit @Called inside `pcall`. Anything but `true` cancels the episode.
---@param protocol? number @`1` or `2`. Defaults to `1`.
---@return JourneyCloseCallEpisodesEngine
function owner.New(emit, protocol)
    assert(type(emit) == "function", "episode observation sink required")
    protocol = protocol or 1
    assert(protocol == 1 or protocol == 2, "unsupported close-call protocol")
    -- `current` is nil until the first episode. Everything that reads it runs after `engine.IsActive` or `engine.Begin`.
    ---@class JourneyCloseCallEpisodesEngine
    local engine, current, counter, armed, quietProof = {}, nil, 0, false, nil ---@type JourneyCloseCallEpisodesEngine, JourneyCloseCallEpisodesEpisode, number, boolean, JourneyCloseCallEpisodesProof?
    -- Protocol 2: the samples since the last packet, and the quiet ones at their end.
    local ordinal, lastTrusted, pending, settlement, summaryLost = 0, nil, nil, nil, false ---@type number, JourneyCloseCallEpisodesTrusted?, JourneyCloseCallEpisodesWindow?, JourneyCloseCallEpisodesWindow?, boolean
    local sticky, clockOffsets = {}, {} ---@type table<string, true>, table<string, JourneyCloseCallEpisodesInterval>

    --- Remembers a fault for the guard segment of the next packet.
    ---@param reason string
    local function Fault(reason)
        local fault = reason == "coverage-gap" and "read-loss" or reason == "uncertainty" and "invalid-read" or reason
        sticky[fault] = true
    end

    ---@param pair? JourneyCloseCallEpisodesClockPair @Untrusted.
    ---@param client? boolean @`true` for a client pair.
    ---@return JourneyCloseCallEpisodesInterval? offset @Nil when the pair is not a usable observation.
    local function ClockOffset(pair, client)
        if not Known(pair) or type(pair) ~= "table" or not Known(pair.observed) or pair.observed ~= true then return nil end
        local wall ---@type number?
        if client then
            if not Known(pair.source) or pair.source ~= "global-time" then return nil end
            wall = pair.clientUnixSecondStartMs
        else wall = pair.serverSecondStartMs end
        local before, after = pair.monotonicBeforeMs, pair.monotonicAfterMs
        if not Number(wall) or wall < 1000 or wall % 1000 ~= 0 or not Number(before) or before ~= floor(before)
            or not Number(after) or after ~= floor(after) or after < before then return nil end
        return { lower = wall - after - CLOCK_ENDPOINT_QUANTIZATION_MS, upper = wall + 1000 - before }
    end

    --- Narrows each clock's offset by this sample's pairs. An empty range means a clock jumped.
    ---@param sample JourneyCloseCallEpisodesStamp @Untrusted.
    ---@return boolean consistent
    local function CheckClocks(sample)
        if protocol ~= 2 then return true end
        if type(sample) ~= "table" then Fault("unknown"); return false end
        local server = ClockOffset(sample.clockPair)
        local client = ClockOffset(sample.clientClockPair, true)
        if not server or not client then Fault("unknown"); return false end
        for key, interval in pairs({ server = server, client = client }) do
            local previous = clockOffsets[key]
            local lower = previous and max(previous.lower, interval.lower) or interval.lower
            local upper = previous and min(previous.upper, interval.upper) or interval.upper
            if lower >= upper then Fault("clock"); return false end
        end
        -- These clocks may have a constant skew. Intersect each with its own prior reads only.
        for key, interval in pairs({ server = server, client = client }) do
            local previous = clockOffsets[key]
            clockOffsets[key] = previous and { lower = max(previous.lower, interval.lower),
                upper = min(previous.upper, interval.upper) } or interval
        end
        return true
    end

    ---@return JourneyCloseCallEpisodesCounts
    local function Counts()
        return { combatActive = 0, encounterActive = 0, notAlive = 0, invalidRead = 0 }
    end

    ---@param sample JourneyCloseCallEpisodesSample
    ---@param previous? JourneyCloseCallEpisodesTrusted
    ---@return JourneyCloseCallEpisodesWindow
    local function Window(sample, previous)
        return { firstSampleOrdinal = ordinal, lastSampleOrdinal = ordinal, sampleCount = 0,
            firstMonotonicMs = floor(sample.precise * 1000), lastMonotonicMs = floor(sample.precise * 1000),
            firstServerSeconds = sample.observedAt, lastServerSeconds = sample.observedAt,
            previousBoundarySampleOrdinal = previous and previous.ordinal or nil,
            previousBoundaryMonotonicMs = previous and floor(previous.precise * 1000) or nil,
            maxObservedGapMs = 0, counts = Counts(), firstActual = sample.precise }
    end

    ---@param window JourneyCloseCallEpisodesWindow
    ---@param sample JourneyCloseCallEpisodesSample
    ---@param valid boolean
    ---@param gap number @Milliseconds since the previous trusted sample.
    local function Add(window, sample, valid, gap)
        window.lastSampleOrdinal, window.lastMonotonicMs = ordinal, floor(sample.precise * 1000)
        window.lastServerSeconds, window.lastActual = sample.observedAt, sample.precise
        window.sampleCount = window.sampleCount + 1
        window.maxObservedGapMs = max(window.maxObservedGapMs, gap)
        if Boolean(sample.combatActive) and sample.combatActive then window.counts.combatActive = window.counts.combatActive + 1 end
        if Boolean(sample.encounterActive) and sample.encounterActive then window.counts.encounterActive = window.counts.encounterActive + 1 end
        if Boolean(sample.playerAlive) and not sample.playerAlive then window.counts.notAlive = window.counts.notAlive + 1 end
        if not valid then window.counts.invalidRead = window.counts.invalidRead + 1 end
    end

    --- Counts a sample into the pending window, and into the settlement while it stays quiet.
    ---@param sample JourneyCloseCallEpisodesSample @Untrusted.
    ---@param valid boolean
    ---@return boolean trusted @`false` when the sample's clocks cannot be used, which cancels the episode.
    local function Track(sample, valid)
        if protocol ~= 2 then return true end
        if ordinal >= MAX_SAMPLE_ORDINAL then summaryLost = true; Fault("read-loss"); return false end
        ordinal = ordinal + 1
        if type(sample) ~= "table" or not Number(sample.precise) or sample.precise * 1000 > MAX_COUNTER
            or not Number(sample.observedAt) or sample.observedAt < 1 or sample.observedAt ~= floor(sample.observedAt)
            or lastTrusted and (sample.precise < lastTrusted.precise or sample.observedAt < lastTrusted.observedAt) then
            summaryLost = true
            Fault("clock")
            return false
        end
        local clocksValid = CheckClocks(sample)
        if not clocksValid then Fault("clock") end
        local previous = lastTrusted
        local gap = previous and ceil((sample.precise - previous.precise) * 1000) or 0
        pending = pending or Window(sample, previous)
        Add(pending, sample, valid and clocksValid, gap)
        local quiet = valid and clocksValid and sample.playerAlive and sample.eligible and sample.sourceValid
            and not sample.combatActive and not sample.encounterActive
        if quiet then
            if not settlement then settlement = Window(sample) end
            -- The first quiet sample has no gap from an earlier active sample in this quiet interval.
            Add(settlement, sample, valid, settlement.sampleCount == 0 and 0 or gap)
        elseif not valid and settlement then
            Add(settlement, sample, false, gap)
        else settlement = nil end
        lastTrusted = { ordinal = ordinal, precise = sample.precise, observedAt = sample.observedAt }
        return clocksValid
    end

    ---@param sequence number
    ---@return JourneyCloseCallEpisodesWindow|JourneyCloseCallEpisodesUnobservedSegment segment @The pending window, ready to send.
    local function Segment(sequence)
        if summaryLost or not pending then return { observed = false, transitionSequence = sequence } end
        local result = util:TableDeepCopy(pending)
        result.observed, result.transitionSequence = true, sequence
        result.firstActual, result.lastActual = nil, nil
        if not result.previousBoundarySampleOrdinal then return { observed = false, transitionSequence = sequence } end
        result.faults = {}
        for _, fault in ipairs({ "invalid-read", "death", "duel", "source-ended", "scope-changed", "auth-changed",
            "consent-ended", "loading", "transport", "clock", "read-loss", "unknown", "reset", "stopped" }) do
            if sticky[fault] then result.faults[#result.faults + 1] = fault end
        end
        if #result.faults == 0 then result.faults = owner.EmptyArray end
        result.settlement = { observed = false }
        if settlement then
            local quiet = util:TableDeepCopy(settlement)
            quiet.observed = true
            -- A window has both clocks until they are removed here.
            quiet.durationLowerBoundMs = floor((quiet.lastActual --[[@as number]] - quiet.firstActual --[[@as number]]) * 1000)
            quiet.firstActual, quiet.lastActual = nil, nil
            quiet.previousBoundarySampleOrdinal, quiet.previousBoundaryMonotonicMs = nil, nil
            quiet.firstServerSeconds, quiet.lastServerSeconds = nil, nil
            result.settlement = quiet
        end
        return result
    end

    --- A new episode needs a fresh quiet sample first.
    local function Disarm()
        armed, quietProof = false, nil
    end

    ---@param phase JourneyCloseCallEpisodesPhase
    ---@param sample JourneyCloseCallEpisodesStamp
    ---@param reason? string
    ---@return JourneyCloseCallEpisodesPacket
    local function Packet(phase, sample, reason)
        current.sequence = current.sequence + 1
        ---@type JourneyCloseCallEpisodesPacket
        local packet = {
            protocol = 1, capability = "journey-close-call-v1", schemaVersion = 2,
            scopeId = current.scopeId, guid = current.guid, sessionId = current.sessionId,
            episodeId = current.episodeId, sequence = current.sequence,
            catalogRevision = current.catalogRevision, policyVersion = current.policyVersion,
            episodeStartedAt = current.startedAt, observedAt = sample.observedAt, phase = phase,
        }
        if protocol == 2 then
            packet.protocol, packet.capability, packet.producerRevision = 2, "journey-close-call-v2", PRODUCER_REVISION
            packet.clientBuild = current.clientBuild
            packet.clockPair, packet.clientClockPair = util:TableDeepCopy(sample.clockPair or { observed = false }), util:TableDeepCopy(sample.clientClockPair or { observed = false })
            packet.guardSegment = Segment(current.sequence)
            pending = nil
        end
        if phase == "cancelled" then
            packet.reason = reason
        else
            packet.combatActive, packet.encounterActive, packet.playerAlive = sample.combatActive, sample.encounterActive, true
            if phase == "settling" or phase == "settled" then
                packet.quietSince = current.quietSince
            end
            if phase == "settled" then
                packet.settledAt = sample.observedAt
                -- A settled packet comes from a full sample, after the phase was settling.
                packet.quietDurationSeconds = sample.precise --[[@as number]] - current.quietPrecise --[[@as number]]
            end
        end
        return packet
    end

    ---@param phase JourneyCloseCallEpisodesPhase
    ---@param sample JourneyCloseCallEpisodesStamp
    ---@param reason? string
    ---@return boolean accepted @`false` also cancels the episode.
    local function Send(phase, sample, reason)
        local packet = Packet(phase, sample, reason)
        if emit(packet) == true then
            return true
        end
        current.phase = "cancelled"
        Fault("transport")
        Disarm()
        if phase ~= "cancelled" then
            emit(Packet("cancelled", sample, "transport"))
        end
        return false
    end

    ---@guard sample is JourneyCloseCallEpisodesSample
    ---@param sample? JourneyCloseCallEpisodesSample @Untrusted.
    ---@return boolean valid
    local function ValidSample(sample)
        return type(sample) == "table" and Number(sample.precise) and Number(sample.observedAt)
            and sample.observedAt > 0 and sample.observedAt == floor(sample.observedAt)
            and Boolean(sample.playerAlive) and Boolean(sample.combatActive) and Boolean(sample.encounterActive)
            and Boolean(sample.eligible) and Boolean(sample.sourceValid)
            and (protocol ~= 2 or type(sample.clockPair) == "table" and sample.clockPair.observed == true)
    end

    ---@param value? number
    ---@return boolean changed @Only between episodes, and only to `1` or `2`.
    function engine.SetProtocol(value)
        if engine.IsActive() or value ~= 1 and value ~= 2 then return false end
        protocol = value
        Disarm()
        pending, settlement, lastTrusted, summaryLost, sticky, clockOffsets = nil, nil, nil, false, {}, {}
        return true
    end

    ---@return boolean
    function engine.IsActive()
        return current ~= nil and (current.phase == "active" or current.phase == "settling")
    end

    ---@param reason? string @Untrusted. Anything but a known reason counts as `"uncertainty"`.
    ---@param sample? JourneyCloseCallEpisodesSample @Untrusted. Dates the cancellation when it is usable.
    ---@return boolean accepted @`false` when there was no active episode or the packet was refused.
    function engine.Cancel(reason, sample)
        Disarm()
        if not engine.IsActive() then
            return false
        end
        if not Known(reason) or type(reason) ~= "string" or not CANCEL_REASONS[reason] then
            reason = "uncertainty"
        end
        Fault(reason)
        if protocol == 2 and sample ~= nil and not CheckClocks(sample) then reason = "clock"; Fault(reason) end
        -- Terminal state precedes the sink, including a rejected or throwing transport.
        current.phase = "cancelled"
        local observed = current.lastAt
        if reason ~= "clock" and reason ~= "uncertainty" and ValidSample(sample) and sample.observedAt >= current.lastAt then
            observed = sample.observedAt
        end
        local terminal = { observedAt = observed } ---@type JourneyCloseCallEpisodesStamp
        if protocol == 2 and type(sample) == "table" and Number(sample.precise) and Number(sample.observedAt)
            and sample.precise >= current.lastPrecise and sample.observedAt >= current.lastAt
            and type(sample.clockPair) == "table" and sample.clockPair.observed == true then
            terminal = { observedAt = sample.observedAt, clockPair = sample.clockPair, clientClockPair = sample.clientClockPair }
        end
        return Send("cancelled", terminal, reason)
    end

    ---@param sample JourneyCloseCallEpisodesSample @Untrusted.
    ---@return boolean active @`false` when there is no episode or it ended.
    function engine.Observe(sample)
        -- A new inactive sample can establish a fresh basis; a faulted episode itself stays terminal.
        if protocol == 2 and not engine.IsActive() then clockOffsets = {} end
        local valid = ValidSample(sample)
        if not Track(sample, valid) then return engine.Cancel("clock") end
        if not valid then
            return engine.Cancel("uncertainty", sample)
        end
        if not engine.IsActive() then
            armed = sample.sourceValid and sample.eligible and sample.playerAlive
                and not sample.combatActive and not sample.encounterActive
            quietProof = armed and { precise = sample.precise, observedAt = sample.observedAt } or nil
            if protocol == 2 then pending, settlement, summaryLost, sticky = nil, nil, false, {} end
            return false
        end
        local reason ---@type string?
        if not sample.sourceValid then
            reason = "source-ended"
        elseif not sample.playerAlive then
            reason = "death"
        elseif not sample.eligible then
            reason = "duel"
        elseif sample.precise < current.lastPrecise or sample.observedAt < current.lastAt then
            reason = "clock"
        elseif sample.precise - current.lastPrecise > current.maximumGap then
            reason = "coverage-gap"
        elseif current.sequence >= MAX_TRANSITIONS - 1 then
            reason = "coverage-gap"
        end
        if reason then
            return engine.Cancel(reason, sample)
        end
        current.lastPrecise, current.lastAt = sample.precise, sample.observedAt
        local changed = current.combatActive ~= sample.combatActive or current.encounterActive ~= sample.encounterActive
        current.combatActive, current.encounterActive = sample.combatActive, sample.encounterActive
        if sample.combatActive or sample.encounterActive then
            if current.phase == "settling" or changed then
                current.phase, current.quietSince, current.quietPrecise = "active", nil, nil
                return Send("active", sample)
            end
            return true
        end
        if current.phase == "active" then
            current.phase, current.quietSince, current.quietPrecise = "settling", sample.observedAt, sample.precise
            return Send("settling", sample)
        end
        -- The phase is settling here, so the quiet clock is set.
        if sample.precise - current.quietPrecise --[[@as number]] >= current.settleSeconds then
            current.phase, armed = "settled", true
            quietProof = { precise = sample.precise, observedAt = sample.observedAt }
            return Send("settled", sample)
        end
        return true
    end

    ---@param context? JourneyCloseCallEpisodesContext @Untrusted.
    ---@param sample JourneyCloseCallEpisodesSample @Untrusted.
    ---@return boolean active
    function engine.Begin(context, sample)
        if engine.IsActive() then
            return engine.Observe(sample)
        end
        if not armed or not ValidSample(sample) or not sample.playerAlive or not sample.eligible
            or not sample.sourceValid or not (sample.combatActive or sample.encounterActive)
            or type(context) ~= "table" or context.schemaVersion ~= 2 or type(context.criteria) ~= "table"
            or type(context.criteria.closeCall) ~= "table" then
            Disarm()
            return false
        end
        local policy = context.criteria.closeCall
        if not String(context.scopeId) or not String(context.guid) or not String(context.sessionId)
            or not String(context.policyVersion) or not Number(context.catalogRevision)
            or context.catalogRevision <= 0 or context.catalogRevision ~= floor(context.catalogRevision)
            or not Number(policy.aliveSettleSeconds) or policy.aliveSettleSeconds <= 0
            or not Number(policy.maximumObservationGapSeconds) or policy.maximumObservationGapSeconds <= 0
            or policy.maximumObservationGapSeconds > policy.aliveSettleSeconds or counter >= MAX_COUNTER
            or not quietProof or sample.precise < quietProof.precise or sample.observedAt < quietProof.observedAt
            or sample.precise - quietProof.precise > policy.maximumObservationGapSeconds then
            Disarm()
            return false
        end
        local episodeId = context.sessionId .. ":combat:" .. format("%.0f", counter + 1)
        if #episodeId > MAX_EPISODE_ID_LENGTH or not episodeId:match("^[A-Za-z0-9][A-Za-z0-9:_.%-]*$") then
            Disarm()
            return false
        end
        if protocol == 2 then
            if not Number(context.clientBuild) or context.clientBuild < 1 or context.clientBuild > MAX_SAMPLE_ORDINAL
                or context.clientBuild ~= floor(context.clientBuild) then Disarm(); return false end
            pending, settlement, summaryLost, sticky = nil, nil, false, {}
            if not Track(sample, true) then Disarm(); return false end
        end
        counter = counter + 1
        current = {
            scopeId = context.scopeId, guid = context.guid, sessionId = context.sessionId,
            clientBuild = context.clientBuild, episodeId = episodeId,
            policyVersion = context.policyVersion, catalogRevision = context.catalogRevision,
            startedAt = sample.observedAt, lastAt = sample.observedAt, lastPrecise = sample.precise,
            settleSeconds = policy.aliveSettleSeconds, maximumGap = policy.maximumObservationGapSeconds,
            phase = "active", sequence = 0,
            combatActive = sample.combatActive, encounterActive = sample.encounterActive,
        }
        Disarm()
        return Send("active", sample)
    end
    return engine
end

-- Strict V2 additions at the journal boundary; legacy phase fields remain owned by its codec.
---@param packet JourneyCloseCallEpisodesPacket @Untrusted.
---@return boolean valid
function owner.ValidateV2(packet)
    ---@guard value is number
    ---@param value any
    ---@param minimum? number @Defaults to 0.
    ---@param maximum? number @Defaults to `MAX_COUNTER`.
    ---@return boolean
    local function Integer(value, minimum, maximum)
        return Number(value) and value >= (minimum or 0) and value <= (maximum or MAX_COUNTER) and value == floor(value)
    end

    ---@guard value is table
    ---@param value any
    ---@param fields string[]
    ---@return boolean exact @Whether the table has every one of the fields, readable, and nothing else.
    local function Shape(value, fields)
        if not Known(value) or type(value) ~= "table" then return false end
        local allowed = {} ---@type table<string, true>
        for _, key in ipairs(fields) do allowed[key] = true; if value[key] == nil then return false end end
        for key, child in pairs(value) do if not Known(key) or not Known(child) or not allowed[key] then return false end end
        return true
    end

    ---@param value? JourneyCloseCallEpisodesClockPair @Untrusted.
    ---@param client? boolean @`true` for a client pair.
    ---@return boolean valid
    local function Pair(value, client)
        if Shape(value, { "observed" }) then return value.observed == false end
        local field = client and "clientUnixSecondStartMs" or "serverSecondStartMs"
        local fields = { "observed", field, "monotonicBeforeMs", "monotonicAfterMs" }
        if client then fields[#fields + 1] = "source" end
        return Shape(value, fields) and value.observed == true and (not client or value.source == "global-time")
            and Integer(value[field], 1000) and value[field] --[[@as number]] % 1000 == 0
            and Integer(value.monotonicBeforeMs) and Integer(value.monotonicAfterMs, value.monotonicBeforeMs)
    end

    ---@param value JourneyCloseCallEpisodesWindow @Untrusted.
    ---@return boolean valid
    local function Window(value)
        if not Integer(value.firstSampleOrdinal, 1, MAX_SAMPLE_ORDINAL)
            or not Integer(value.lastSampleOrdinal, value.firstSampleOrdinal, MAX_SAMPLE_ORDINAL)
            or not Integer(value.sampleCount, 1, MAX_SAMPLE_ORDINAL)
            or value.lastSampleOrdinal - value.firstSampleOrdinal + 1 ~= value.sampleCount
            or not Integer(value.firstMonotonicMs) or not Integer(value.lastMonotonicMs, value.firstMonotonicMs)
            or not Integer(value.maxObservedGapMs)
            or not Shape(value.counts, { "combatActive", "encounterActive", "notAlive", "invalidRead" }) then return false end
        ---@param _ string
        ---@param count number
        for _, count in pairs(value.counts) do if not Integer(count, 0, value.sampleCount) then return false end end
        return true
    end
    if not Integer(packet.clientBuild, 1, MAX_SAMPLE_ORDINAL) or not String(packet.producerRevision) or not packet.producerRevision:match("^[A-Za-z0-9][A-Za-z0-9:_.%-]*$")
        or not Pair(packet.clockPair) or not Pair(packet.clientClockPair, true) then return false end
    local guard = packet.guardSegment
    if Shape(guard, { "observed", "transitionSequence" }) then
        return guard.observed == false and guard.transitionSequence == packet.sequence
    end
    if not Shape(guard, { "observed", "transitionSequence", "firstSampleOrdinal", "lastSampleOrdinal", "sampleCount",
        "previousBoundarySampleOrdinal", "previousBoundaryMonotonicMs", "firstMonotonicMs", "lastMonotonicMs",
        "firstServerSeconds", "lastServerSeconds", "maxObservedGapMs", "counts", "faults", "settlement" })
        or guard.observed ~= true or guard.transitionSequence ~= packet.sequence or not Window(guard)
        or not Integer(guard.firstServerSeconds, 1) or not Integer(guard.lastServerSeconds, guard.firstServerSeconds)
        or not Integer(guard.previousBoundarySampleOrdinal, 1, MAX_SAMPLE_ORDINAL)
        or guard.previousBoundarySampleOrdinal + 1 ~= guard.firstSampleOrdinal
        or not Integer(guard.previousBoundaryMonotonicMs, 0, guard.firstMonotonicMs) then return false end
    if type(guard.faults) ~= "table" then return false end
    ---@type table<string, true>
    local valid = { ["invalid-read"] = true, death = true, duel = true, ["source-ended"] = true, ["scope-changed"] = true,
        ["auth-changed"] = true, ["consent-ended"] = true, loading = true, transport = true, clock = true,
        ["read-loss"] = true, unknown = true, reset = true, stopped = true }
    local seen = {} ---@type table<string, true>
    if #guard.faults == 0 and guard.faults ~= owner.EmptyArray then return false end
    for key, fault in pairs(guard.faults) do
        if not Integer(key, 1, #guard.faults) or not Known(fault) or not valid[fault] or seen[fault] then return false end
        seen[fault] = true
    end
    local quiet = guard.settlement
    if Shape(quiet, { "observed" }) then return quiet.observed == false end
    return Shape(quiet, { "observed", "firstSampleOrdinal", "lastSampleOrdinal", "sampleCount", "firstMonotonicMs",
        "lastMonotonicMs", "maxObservedGapMs", "durationLowerBoundMs", "counts" }) and quiet.observed == true
        and Window(quiet) and Integer(quiet.durationLowerBoundMs)
        and quiet.durationLowerBoundMs <= quiet.lastMonotonicMs - quiet.firstMonotonicMs
        and quiet.durationLowerBoundMs >= quiet.lastMonotonicMs - quiet.firstMonotonicMs - 1
        and quiet.lastSampleOrdinal <= guard.lastSampleOrdinal and quiet.lastMonotonicMs <= guard.lastMonotonicMs
end

-- The offer is written only by a desktop that implements the lifecycle receiver.
-- Policy intake alone does not offer or enable this protocol.
local frame = CreateFrame("Frame")
if ns.Safety then ns.Safety.GuardFrame("journey-episodes", frame) end
-- The engine, what its episode is bound to, and the beacon that was current when it was bound.
local engine, context, sourceOwner, bootstrap, offeredActive, eventsReady, engineProtocol = nil, nil, nil, false, false, false, nil ---@type JourneyCloseCallEpisodesEngine?, JourneyCloseCallEpisodesContext?, ClientBeaconModule?, boolean, boolean, boolean, number?

--- Calls a game API that may be missing or may fail.
---@generic T
---@param fn? fun(...: any): T?
---@param ... any
---@return T? value @Nil when the API is missing, failed, or answered a secret value.
local function Read(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, ...)
    if ok and Known(value) then return value end
end

---@return ClientBeaconModule? beacon @Nil when the namespace and the module registry disagree about it.
local function Beacon()
    local direct = ns.ClientBeacon
    local registered = Read(ns.GetModule, ns, "ClientBeacon", true)
    if direct and registered and direct ~= registered then return nil end
    return direct or registered
end

---@return boolean? offered @Truthy when the desktop offers close call episodes and everything they need is present.
local function Offered()
    local config = ns.CLIENT_CONFIG
    return type(config) == "table" and (config.journeyCloseCallProtocol == 1 or config.journeyCloseCallProtocol == 2)
        and config.enableJourneyMetadata == true and config.enableJourneys == true and config.enableClientBeacon == true
        and type(Beacon()) == "table"
        and type(ns.coreutil.GetDuelerInfo) == "function"
end

---@return number? protocol @`1` or `2` when close call episodes can be observed now.
function owner.GetProtocol()
    local beacon = Beacon()
    local protocol = ns.CLIENT_CONFIG and ns.CLIENT_CONFIG.journeyCloseCallProtocol
    return Offered() and eventsReady and type(beacon) == "table"
        and Read(beacon.IsEnabled, beacon) == true and protocol or nil
end

--- Reads the player once. Unreadable values are left out, and the engine checks every field (see `JourneyCloseCallEpisodesSample`).
--- Protocol 2 brackets each wall clock with the monotonic clock.
local function Sample()
    local journal, beacon = ns.JourneyJournal, Beacon()
    local dead = Read(UnitIsDeadOrGhost, "player")
    local alive ---@type boolean?
    if Boolean(dead) then alive = not dead end
    local precise, observedAt, clockPair, clientClockPair ---@type number?, number?, JourneyCloseCallEpisodesClockPair?, JourneyCloseCallEpisodesClockPair?
    if ns.CLIENT_CONFIG.journeyCloseCallProtocol == 2 then
        local before = Read(GetTimePreciseSec)
        observedAt = Read(GetServerTime)
        local after = Read(GetTimePreciseSec)
        clockPair, clientClockPair = { observed = false }, { observed = false }
        if Number(before) and Number(after) and after >= before and after * 1000 <= MAX_COUNTER
            and Number(observedAt) and observedAt > 0 and observedAt == floor(observedAt)
            and observedAt * 1000 <= MAX_COUNTER then
            precise = after
            clockPair = { observed = true, serverSecondStartMs = observedAt * 1000,
                monotonicBeforeMs = floor(before * 1000), monotonicAfterMs = ceil(after * 1000) }
            local wall = Read(time)
            local wallAfter = Read(GetTimePreciseSec)
            if not Number(wallAfter) or wallAfter < after or wallAfter * 1000 > MAX_COUNTER then
                precise = nil
            else
                precise = wallAfter
                if Number(wall) and wall > 0 and wall == floor(wall) and wall * 1000 <= MAX_COUNTER then
                    clientClockPair = { observed = true, source = "global-time", clientUnixSecondStartMs = wall * 1000,
                        monotonicBeforeMs = floor(after * 1000), monotonicAfterMs = ceil(wallAfter * 1000) }
                end
            end
        end
    else precise, observedAt = Read(GetTimePreciseSec), Read(GetServerTime) end
    return {
        precise = precise, observedAt = observedAt, clockPair = clockPair, clientClockPair = clientClockPair,
        combatActive = Read(UnitAffectingCombat, "player"), encounterActive = Read(C_InstanceEncounter.IsEncounterInProgress),
        playerAlive = alive,
        eligible = beacon and Read(beacon.CanObserveJourneyCombat, beacon),
        sourceValid = context and beacon == sourceOwner and Read(journal.CloseCallEpisodeAllowed, context) or false,
    }
end

--- Cancels the episode and forgets its source.
---@param reason string
local function Reset(reason)
    bootstrap = false
    if engine then engine.Cancel(reason) end
    context, sourceOwner = nil, nil
end
if ns.Safety then
    ns.Safety.OnTrip("journey-episodes", function()
        eventsReady, offeredActive = false, false
        Reset("source-ended")
    end)
end

--- Checks the offer and the source, then feeds the engine one sample.
---@param starting? boolean @`true` for an event that starts combat, which the caller handles with `Begin`.
local function Observe(starting)
    if owner.GetProtocol() == nil or engineProtocol ~= owner.GetProtocol() then
        offeredActive = false
        Reset("source-ended")
        frame:SetScript("OnUpdate", nil)
        return
    end
    local beacon = Beacon()
    if sourceOwner and beacon ~= sourceOwner then Reset("source-ended") end
    if not context then
        context = ns.JourneyJournal.CloseCallEpisodeContext()
        sourceOwner = context and beacon or nil
    end
    if not context then return end
    local sample = Sample()
    if not sample.sourceValid then
        Reset("source-ended")
        return
    end
    -- The scripts that call this are only set once there is an engine.
    if bootstrap and starting ~= true then engine --[[@as JourneyCloseCallEpisodesEngine]].Observe(sample) end
end

---@type WowEvent[]
local EVENTS = {
    "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "ENCOUNTER_START", "ENCOUNTER_END", "PLAYER_DEAD",
    "PLAYER_ENTERING_WORLD", "PLAYER_LEAVING_WORLD", "LOADING_SCREEN_ENABLED", "LOADING_SCREEN_DISABLED",
    "DUEL_REQUESTED", "DUEL_TO_THE_DEATH_REQUESTED", "DUEL_INBOUNDS", "DUEL_OUTOFBOUNDS", "DUEL_FINISHED",
}

--- Registers the events and creates or reconfigures the engine for what the desktop offers now.
function owner.Refresh()
    Reset("source-ended")
    eventsReady = false
    frame:UnregisterAllEvents()
    frame:RegisterEvent("PLAYER_LOGIN")
    frame:RegisterEvent("PLAYER_LOGOUT")
    if not Offered() then
        offeredActive = false
        frame:SetScript("OnUpdate", nil)
        return
    end
    eventsReady = true
    for _, event in ipairs(EVENTS) do
        if not ns.coreutil.FrameRegisterEvent(frame, event)
            or Read(frame.IsEventRegistered, frame, event) ~= true then
            eventsReady = false
        end
    end
    local requested = ns.CLIENT_CONFIG.journeyCloseCallProtocol
    if engine and engineProtocol ~= requested then
        if not engine.SetProtocol(requested) then return end
        engineProtocol = requested
    end
    if owner.GetProtocol() == nil then
        offeredActive = false
        frame:SetScript("OnUpdate", nil)
        return
    end
    offeredActive = true
    local protocol = owner.GetProtocol()
    if not engine then
        engine = owner.New(function(packet) return ns.JourneyJournal.DeliverCloseCallEpisode(packet) end, protocol)
    elseif engineProtocol ~= protocol then
        if not engine.SetProtocol(protocol) then offeredActive = false; return end
    end
    engineProtocol = protocol
    -- Constant-work, offer-gated native guard samples; V2 carries actual continuity summaries.
    -- Causal low-health detection remains disk-event-driven, never a health poll.
    frame:SetScript("OnUpdate", function() Observe() end)
end
frame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then owner.Refresh(); return end
    if owner.GetProtocol() == nil then
        offeredActive = false
        Reset("source-ended")
        frame:SetScript("OnUpdate", nil)
        return
    end
    if not offeredActive then owner.Refresh(); return end
    if event == "PLAYER_LOGOUT" or event == "PLAYER_LEAVING_WORLD" or event == "PLAYER_ENTERING_WORLD"
        or event == "LOADING_SCREEN_ENABLED" or event == "LOADING_SCREEN_DISABLED" then
        Reset("coverage-gap")
        return
    end
    if event == "PLAYER_DEAD" then
        if engine then engine.Cancel("death", Sample()) end
        bootstrap = false
        return
    end
    if event:sub(1, 5) == "DUEL_" then
        if engine then engine.Cancel("duel", Sample()) end
        bootstrap = false
        return
    end
    Observe(event == "PLAYER_REGEN_DISABLED" or event == "ENCOUNTER_START")
    if not context or not engine then return end
    local sample = Sample()
    if event == "PLAYER_REGEN_ENABLED" or event == "ENCOUNTER_END" then
        if sample.sourceValid and sample.eligible == true and sample.playerAlive == true
            and sample.combatActive == false and sample.encounterActive == false then
            bootstrap = true
            engine.Observe(sample)
        end
    elseif event == "PLAYER_REGEN_DISABLED" or event == "ENCOUNTER_START" then
        if bootstrap then
            if not engine.IsActive() then
                local nextContext = ns.JourneyJournal.CloseCallEpisodeContext()
                if not nextContext then Reset("source-ended"); return end
                context = nextContext
                sample = Sample()
            end
            engine.Begin(context, sample)
        end
    end
end)
owner.Refresh()
