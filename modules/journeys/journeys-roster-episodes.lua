-- dependencies: validate, module, util

local ns = select(2, ...) ---@class ns @The addon namespace.
local util = ns:GetModule("Util") ---@type UtilModule

---@class JourneyRosterEpisodesPresentation @How a memory is shown.
---@field public repetition { scope: string, cooldownSeconds: number }
---@field public capture { preSeconds: number, postSeconds: number }

---@class JourneyRosterEpisodesPolicy @The checked part of the criteria that an episode keeps.
---@field public maximumLivingPartyMembers number
---@field public maximumLivingRaidMembers number
---@field public maximumLivingRaidPercent number
---@field public sustainedRecoverySeconds number
---@field public clutchPresentation JourneyRosterEpisodesPresentation
---@field public comebackPresentation JourneyRosterEpisodesPresentation

---@class JourneyRosterEpisodesMember
---@field public guid string
---@field public alive boolean

---@class JourneyRosterEpisodesSnapshot @A checked roster read, with the members sorted by GUID.
---@field public preciseSeconds number
---@field public serverSeconds number
---@field public groupKind "party"|"raid"
---@field public participants number
---@field public living number
---@field public playerAlive boolean
---@field public members JourneyRosterEpisodesMember[]
---@field public cohort string @Every member GUID in order, joined by `|`.

---@class JourneyRosterEpisodesRecovery
---@field public from JourneyRosterEpisodesSnapshot
---@field public through JourneyRosterEpisodesSnapshot

---@alias JourneyRosterEpisodesGapReason "clock"|"uncertainty"

---@class JourneyRosterEpisodesEpisode @The episode being observed.
---@field public context JourneyEncounterEpisodesContext @The binding, with `episodeId`.
---@field public policy JourneyRosterEpisodesPolicy
---@field public first JourneyRosterEpisodesSnapshot
---@field public last JourneyRosterEpisodesSnapshot
---@field public complete boolean @`false` once any observation was lost. It never turns `true` again.
---@field public reason? JourneyRosterEpisodesGapReason @Why it is not complete.
---@field public firstLow? JourneyRosterEpisodesSnapshot
---@field public lowPoint? JourneyRosterEpisodesSnapshot
---@field public lastAbove? JourneyRosterEpisodesSnapshot
---@field public crossingFrom? JourneyRosterEpisodesSnapshot
---@field public thresholdCrossing? JourneyRosterEpisodesSnapshot
---@field public recoveryStart? JourneyRosterEpisodesSnapshot
---@field public recovery? JourneyRosterEpisodesRecovery

---@class JourneyRosterEpisodesResult @What a finished episode observed. Candidates are observations, not verdicts.
---@field public context JourneyEncounterEpisodesContext
---@field public criteria JourneyRosterEpisodesPolicy
---@field public first JourneyRosterEpisodesSnapshot
---@field public firstLow? JourneyRosterEpisodesSnapshot
---@field public crossingFrom? JourneyRosterEpisodesSnapshot
---@field public thresholdCrossing? JourneyRosterEpisodesSnapshot
---@field public lowPoint? JourneyRosterEpisodesSnapshot
---@field public recovery? JourneyRosterEpisodesRecovery
---@field public finish? JourneyRosterEpisodesSnapshot
---@field public encounterEndObserved boolean
---@field public continuity "complete"|"gap"
---@field public reason? JourneyRosterEpisodesGapReason
---@field public victoryObserved boolean
---@field public clutchCandidate boolean
---@field public comebackCandidate boolean
---@field public groupDefeatedObserved boolean

---@class JourneyRosterEpisodesUnobserved @Stands for something that was not observed.
---@field public observed false

---@class JourneyRosterEpisodesTimed
---@field public observedAtServerSeconds number
---@field public elapsedSeconds number @On the precise clock, since the episode started.

---@class JourneyRosterEpisodesObservedFrame : JourneyRosterEpisodesTimed @Who was alive at one moment.
---@field public observed true
---@field public aliveMask string @One `1` or `0` per cohort member.

---@alias JourneyRosterEpisodesFrame JourneyRosterEpisodesObservedFrame|JourneyRosterEpisodesUnobserved

---@class JourneyRosterEpisodesObservedClock : JourneyRosterEpisodesTimed
---@field public observed true

---@class JourneyRosterEpisodesObservedLoss
---@field public observed true
---@field public reason string
---@field public clock JourneyRosterEpisodesObservedClock|JourneyRosterEpisodesUnobserved

---@class JourneyRosterEpisodesEvidence @The compact form of a result that goes into a terminal encounter packet.
---@field public provenance string @`ROSTER_PROVENANCE`.
---@field public episodeId string
---@field public groupKind "party"|"raid"
---@field public cohort string[] @Member GUIDs in ascending order.
---@field public frames table<string, JourneyRosterEpisodesFrame> @By each name in `ROSTER_FRAME_ROLES`.
---@field public loss JourneyRosterEpisodesObservedLoss|JourneyRosterEpisodesUnobserved

-- Pure player-roster evidence. No game API adapter, transport, footage or award authority.
---@class JourneyRosterEpisodes
local owner = {}
ns.JourneyRosterEpisodes = owner
local MAX_INTEGER, MAX_TECHNICAL_ID = 9007199254740991, 0xffffffff
local MIN_GROUP_MEMBERS, MAX_PARTY_MEMBERS, MAX_RAID_MEMBERS = 2, 5, 40
-- Technical lifetime bound: saturation stops new episodes rather than evicting deduplication evidence.
local MAX_OBSERVED_EPISODES = 4096
local ROSTER_PROVENANCE = "native-player-roster-v1"
local ROSTER_FRAME_ROLES = { "first", "firstLow", "crossingFrom", "thresholdCrossing", "lowPoint", "recoveryFrom", "recoveryThrough", "finish" }

local Known = ns.validate.IsKnown
local GetNumber = ns.validate.GetNumber

---@guard value is table
---@param value any
---@return boolean @`true` for a readable table without a metatable.
local function Plain(value)
    return Known(value) and type(value) == "table" and getmetatable(value) == nil
end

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
---@return boolean @`true` for a readable identifier of at most 128 characters.
local function Opaque(value)
    return Known(value) and type(value) == "string" and #value <= 128
        and value:match("^[A-Za-z0-9][A-Za-z0-9:_.%-]*$") ~= nil
end

---@guard value is string
---@param value any
---@return boolean @`true` for a readable player GUID with a realm and a nonzero 8 digit ID.
local function PlayerGuid(value)
    if not Known(value) or type(value) ~= "string" or #value > 128 then
        return false
    end
    local realm, player = value:match("^Player%-([1-9]%d*)%-([0-9A-F]+)$")
    return realm ~= nil and #player == 8 and tonumber(player, 16) > 0
        and Integer(tonumber(realm), 1, MAX_TECHNICAL_ID)
end

---@param value? JourneyMemoryPolicySection @Untrusted.
---@return boolean valid
local function Presentation(value)
    return Plain(value) and Plain(value.repetition) and Known(value.repetition.scope)
        and value.repetition.scope == "episode" and Number(value.repetition.cooldownSeconds)
        and Plain(value.capture) and Number(value.capture.preSeconds) and Number(value.capture.postSeconds)
end

---@param value? table<string, JourneyMemoryPolicySection> @Untrusted. The criteria of the memory policy, of which `clutchVictory` and `comeback` are read.
---@return JourneyRosterEpisodesPolicy? policy @Copied, so a later policy change cannot reach a running episode.
local function Policy(value)
    if not Plain(value) then
        return nil
    end
    local clutch, comeback = value.clutchVictory, value.comeback
    if not Presentation(clutch) or not Presentation(comeback)
        or not Integer(clutch.maximumLivingPartyMembers, 0, MAX_PARTY_MEMBERS)
        or not Integer(clutch.maximumLivingRaidMembers, 0, MAX_RAID_MEMBERS)
        or not Number(clutch.maximumLivingRaidPercent) or clutch.maximumLivingRaidPercent > 100
        or not Number(comeback.sustainedRecoverySeconds) then
        return nil
    end
    return {
        maximumLivingPartyMembers = clutch.maximumLivingPartyMembers,
        maximumLivingRaidMembers = clutch.maximumLivingRaidMembers,
        maximumLivingRaidPercent = clutch.maximumLivingRaidPercent,
        sustainedRecoverySeconds = comeback.sustainedRecoverySeconds,
        clutchPresentation = { capture = { preSeconds = clutch.capture.preSeconds, postSeconds = clutch.capture.postSeconds },
            repetition = { scope = clutch.repetition.scope, cooldownSeconds = clutch.repetition.cooldownSeconds } },
        comebackPresentation = { capture = { preSeconds = comeback.capture.preSeconds, postSeconds = comeback.capture.postSeconds },
            repetition = { scope = comeback.repetition.scope, cooldownSeconds = comeback.repetition.cooldownSeconds } }
    }
end

---@param value? JourneyRosterReaderSnapshot @Untrusted.
---@param actor? string @The player's GUID, who must be a member.
---@return JourneyRosterEpisodesSnapshot? snapshot @Nil unless every member is a present, connected, distinct player.
local function Snapshot(value, actor)
    if not Plain(value) or not Number(value.preciseSeconds) or not Integer(value.serverSeconds, 1, MAX_INTEGER)
        or not Known(value.groupKind) or (value.groupKind ~= "party" and value.groupKind ~= "raid")
        or not Integer(value.expectedMembers, MIN_GROUP_MEMBERS,
            value.groupKind == "party" and MAX_PARTY_MEMBERS or MAX_RAID_MEMBERS)
        or not Plain(value.members) then
        return nil
    end
    local members, seen, living, playerAlive = {}, {}, 0, nil ---@type JourneyRosterEpisodesMember[], table<string, true>, number, boolean?
    for index = 1, value.expectedMembers do
        local member = value.members[index]
        if not Plain(member) or not PlayerGuid(member.guid) or seen[member.guid]
            or not Known(member.alive) or type(member.alive) ~= "boolean"
            or not Known(member.present) or member.present ~= true
            or not Known(member.connected) or member.connected ~= true then
            return nil
        end
        seen[member.guid] = true
        members[#members + 1] = { guid = member.guid, alive = member.alive }
        living = living + (member.alive and 1 or 0)
        if member.guid == actor then
            playerAlive = member.alive
        end
    end
    for index in pairs(value.members) do
        if not Integer(index, 1, value.expectedMembers) then
            return nil
        end
    end
    if playerAlive == nil then
        return nil
    end
    table.sort(members, function(left, right) return left.guid < right.guid end)
    local ids = {} ---@type string[]
    for index, member in ipairs(members) do
        ids[index] = member.guid
    end
    return { preciseSeconds = value.preciseSeconds, serverSeconds = value.serverSeconds,
        groupKind = value.groupKind, participants = value.expectedMembers, living = living,
        playerAlive = playerAlive, members = members, cohort = table.concat(ids, "|") }
end

---@param snapshot JourneyRosterEpisodesSnapshot
---@param policy JourneyRosterEpisodesPolicy
---@return boolean low @Whether few enough members are alive for a clutch.
local function Low(snapshot, policy)
    if snapshot.groupKind == "party" then
        return snapshot.living <= policy.maximumLivingPartyMembers
    end
    return snapshot.living <= policy.maximumLivingRaidMembers
        and snapshot.living * 100 <= policy.maximumLivingRaidPercent * snapshot.participants
end

-- The adapter must report every loss of observation. A later complete snapshot never repairs a gap.
---@return JourneyRosterEpisodesEngine
function owner.New()
    -- `current` is nil between episodes. The local functions below only run while there is one.
    ---@class JourneyRosterEpisodesEngine
    local engine, current, observedIds, observedCount, latestObserved = {}, nil, {}, 0, nil ---@type JourneyRosterEpisodesEngine, JourneyRosterEpisodesEpisode, table<string, true>, number, JourneyEncounterEpisodesClock?

    ---@param reason JourneyRosterEpisodesGapReason
    local function Gap(reason)
        current.complete, current.reason, current.recoveryStart = false, reason, nil
    end

    ---@param value? JourneyRosterReaderSnapshot @Untrusted.
    ---@return JourneyRosterEpisodesSnapshot? snapshot @Nil when the read was unusable, which is a gap.
    local function Observe(value)
        local snapshot = Snapshot(value, current.context.guid)
        if not snapshot then
            Gap("uncertainty")
            return nil
        end
        if snapshot.preciseSeconds < current.last.preciseSeconds or snapshot.serverSeconds < current.last.serverSeconds then
            Gap("clock")
            return nil
        end
        local comparable = snapshot.groupKind == current.first.groupKind and snapshot.cohort == current.first.cohort
        if not comparable then
            Gap("uncertainty")
        end
        current.last = snapshot
        latestObserved = { preciseSeconds = snapshot.preciseSeconds, serverSeconds = snapshot.serverSeconds }
        if not current.complete then
            -- Loss stays sticky, but full original-cohort snapshots still establish raw minima.
            if comparable and Low(snapshot, current.policy) then
                current.firstLow = current.firstLow or snapshot
                if not current.lowPoint or snapshot.living < current.lowPoint.living then
                    current.lowPoint = snapshot
                end
            end
            return snapshot
        end
        if Low(snapshot, current.policy) then
            current.firstLow = current.firstLow or snapshot
            if not current.lowPoint or snapshot.living < current.lowPoint.living then
                current.lowPoint = snapshot
            end
            if current.lastAbove and not current.thresholdCrossing then
                current.crossingFrom, current.thresholdCrossing = current.lastAbove, snapshot
            end
            current.recoveryStart = nil
        else
            current.lastAbove = snapshot
            if current.thresholdCrossing then
                current.recoveryStart = current.recoveryStart or snapshot
                if not current.recovery and snapshot.preciseSeconds - current.recoveryStart --[[@as JourneyRosterEpisodesSnapshot]].preciseSeconds
                    >= current.policy.sustainedRecoverySeconds then
                    current.recovery = { from = current.recoveryStart, through = snapshot }
                end
            end
        end
        return snapshot
    end

    ---@return boolean
    function engine.IsActive()
        return current ~= nil
    end

    --- Drops the episode. Its ID cannot be observed again.
    function engine.Cancel()
        current = nil ---@type JourneyRosterEpisodesEpisode
    end

    ---@param context? JourneyEncounterEpisodesContext @Untrusted. A binding with `episodeId` and `criteria`.
    ---@param snapshot? JourneyRosterReaderSnapshot @Untrusted.
    ---@param consent? boolean @Anything but `true` drops the episode.
    ---@return boolean started @Also `true` for a repeat of the start that is already active.
    function engine.Begin(context, snapshot, consent)
        if not Known(consent) or consent ~= true then
            current = nil ---@type JourneyRosterEpisodesEpisode
            return false
        end
        if not Plain(context) or not Opaque(context.episodeId) or not PlayerGuid(context.guid) then
            current = nil ---@type JourneyRosterEpisodesEpisode
            return false
        end
        local binding = ns.JourneyEncounterEpisodes.CopyContext(context)
        if not binding then
            current = nil ---@type JourneyRosterEpisodesEpisode
            return false
        end
        if current and context.episodeId == current.context.episodeId then
            ---@param field string
            ---@param value string|number|boolean
            for field, value in pairs(current.context) do
                if field ~= "policyVersion" and field ~= "episodeId" and binding[field] ~= value then
                    current = nil ---@type JourneyRosterEpisodesEpisode
                    return false
                end
            end
            -- A duplicate START cannot replace the owned policy snapshot mid-episode.
            return true
        end
        -- Retired or partial occurrences cannot be resurrected after cancellation, consent loss or replacement.
        if observedIds[context.episodeId] then
            return false
        end
        current = nil ---@type JourneyRosterEpisodesEpisode
        if observedCount >= MAX_OBSERVED_EPISODES then
            return false
        end
        observedIds[context.episodeId], observedCount = true, observedCount + 1
        local policy = Policy(context.criteria)
        local first = Snapshot(snapshot, context.guid)
        if not policy or not first then
            return false
        end
        if latestObserved and (first.preciseSeconds <= latestObserved.preciseSeconds
            or first.serverSeconds < latestObserved.serverSeconds) then
            return false
        end
        latestObserved = { preciseSeconds = first.preciseSeconds, serverSeconds = first.serverSeconds }
        binding.episodeId = context.episodeId
        current = { context = binding, policy = policy, first = first, last = first, complete = true }
        Observe(snapshot)
        return true
    end

    ---@param snapshot? JourneyRosterReaderSnapshot @Untrusted.
    ---@param consent? boolean @Anything but `true` drops the episode.
    ---@return boolean observed
    function engine.Observe(snapshot, consent)
        if not Known(consent) or consent ~= true then
            current = nil ---@type JourneyRosterEpisodesEpisode
            return false
        end
        return current ~= nil and Observe(snapshot) ~= nil
    end

    --- Records that an observation was lost.
    function engine.Gap()
        if current then
            Gap("uncertainty")
        end
    end

    ---@param success? boolean @Untrusted. Whether the encounter ended in a kill.
    ---@param snapshot? JourneyRosterReaderSnapshot @Untrusted.
    ---@param consent? boolean @Anything but `true` drops the episode.
    ---@return JourneyRosterEpisodesResult? result @A copy that shares nothing with the engine.
    function engine.Finish(success, snapshot, consent)
        if not Known(consent) or consent ~= true then
            current = nil ---@type JourneyRosterEpisodesEpisode
            return nil
        end
        if not current then
            return nil
        end
        local finish = Observe(snapshot)
        local observedEnd = Known(success) and type(success) == "boolean"
        if not observedEnd then
            Gap("uncertainty")
        end
        local episode = current
        current = nil ---@type JourneyRosterEpisodesEpisode
        return util:TableDeepCopy({ context = episode.context, criteria = episode.policy, first = episode.first,
            firstLow = episode.firstLow, crossingFrom = episode.crossingFrom, thresholdCrossing = episode.thresholdCrossing,
            lowPoint = episode.lowPoint, recovery = episode.recovery, finish = finish,
            encounterEndObserved = observedEnd,
            continuity = episode.complete and "complete" or "gap", reason = episode.reason,
            victoryObserved = Known(success) and success == true,
            clutchCandidate = episode.complete and Known(success) and success == true and finish ~= nil
                and Low(finish, episode.policy) or false,
            comebackCandidate = episode.complete and Known(success) and success == true and episode.recovery ~= nil,
            groupDefeatedObserved = episode.complete and finish ~= nil and finish.living == 0 or false })
    end
    return engine
end

-- Compact observations inherit the independently admitted terminal's binding. No verdict crosses this boundary.
---@param episode? JourneyRosterEpisodesResult @Untrusted.
---@param terminal? JourneyEncounterEpisodesPacket @Untrusted. The `ended` or `abandoned` packet of the same episode.
---@param origin? JourneyEncounterEpisodesClock @Untrusted. The clocks at the start of the episode.
---@return JourneyRosterEpisodesEvidence? evidence
function owner.ToEvidence(episode, terminal, origin)
    if not Plain(episode) or not Plain(episode.context) or not Plain(terminal) or not Plain(origin)
        or not Number(origin.preciseSeconds) or not Integer(origin.serverSeconds, 1, MAX_INTEGER)
        or not Known(terminal.phase) or (terminal.phase ~= "ended" and terminal.phase ~= "abandoned")
        or not Number(terminal.elapsedSeconds) or not Integer(terminal.observedAtServerSeconds, 1, MAX_INTEGER)
        or not Known(terminal.startedAtServerSeconds) or terminal.startedAtServerSeconds ~= origin.serverSeconds
        or terminal.observedAtServerSeconds < origin.serverSeconds
        or not Opaque(episode.context.episodeId) or not Known(terminal.episodeId)
        or episode.context.episodeId ~= terminal.episodeId or not PlayerGuid(episode.context.guid) then
        return nil
    end
    local binding = ns.JourneyEncounterEpisodes.CopyContext(terminal)
    if not binding then
        return nil
    end
    ---@param field string
    ---@param value string|number|boolean
    for field, value in pairs(episode.context) do
        if not Known(value) or field ~= "episodeId" and binding[field] ~= value then
            return nil
        end
    end
    local first = episode.first
    if not Plain(first) or not Known(first.groupKind) or (first.groupKind ~= "party" and first.groupKind ~= "raid")
        or not Integer(first.participants, MIN_GROUP_MEMBERS,
            first.groupKind == "party" and MAX_PARTY_MEMBERS or MAX_RAID_MEMBERS) or not Plain(first.members) then
        return nil
    end
    local cohort, actor = {}, false ---@type string[], boolean
    for index = 1, first.participants do
        local member = first.members[index]
        if not Plain(member) or not PlayerGuid(member.guid) or index > 1 and cohort[index - 1] >= member.guid then
            return nil
        end
        cohort[index], actor = member.guid, actor or member.guid == episode.context.guid
    end
    if not actor then
        return nil
    end
    local cohortKey = table.concat(cohort, "|")

    ---@param snapshot? JourneyRosterEpisodesSnapshot @Untrusted.
    ---@return JourneyRosterEpisodesFrame? frame @Nil when the snapshot does not belong to this episode.
    local function Frame(snapshot)
        if not Known(snapshot) then
            return nil
        end
        if snapshot == nil then
            return { observed = false }
        end
        if not Plain(snapshot) or not Known(snapshot.groupKind) or snapshot.groupKind ~= first.groupKind
            or not Known(snapshot.participants) or snapshot.participants ~= first.participants
            or not Known(snapshot.cohort) or snapshot.cohort ~= cohortKey or not Plain(snapshot.members)
            or not Number(snapshot.preciseSeconds) or not Integer(snapshot.serverSeconds, 1, MAX_INTEGER) then
            return nil
        end
        local elapsed = snapshot.preciseSeconds - origin.preciseSeconds
        if elapsed < 0 or elapsed > terminal.elapsedSeconds or snapshot.serverSeconds < origin.serverSeconds
            or snapshot.serverSeconds > terminal.observedAtServerSeconds then
            return nil
        end
        local mask = {} ---@type string[]
        for index, guid in ipairs(cohort) do
            local member = snapshot.members[index]
            if not Plain(member) or not Known(member.guid) or member.guid ~= guid
                or not Known(member.alive) or type(member.alive) ~= "boolean" then
                return nil
            end
            mask[index] = member.alive and "1" or "0"
        end
        for index in pairs(snapshot.members) do
            if not Integer(index, 1, #cohort) then
                return nil
            end
        end
        return { observed = true, observedAtServerSeconds = snapshot.serverSeconds,
            elapsedSeconds = elapsed, aliveMask = table.concat(mask) }
    end
    local recovery = episode.recovery
    if not Known(recovery) or recovery ~= nil and not Plain(recovery) then
        return nil
    end
    ---@type table<string, JourneyRosterEpisodesSnapshot?>
    local snapshots = { first = first, firstLow = episode.firstLow, crossingFrom = episode.crossingFrom,
        thresholdCrossing = episode.thresholdCrossing, lowPoint = episode.lowPoint,
        recoveryFrom = recovery and recovery.from, recoveryThrough = recovery and recovery.through, finish = episode.finish }
    local frames = {} ---@type table<string, JourneyRosterEpisodesFrame>
    for _, role in ipairs(ROSTER_FRAME_ROLES) do
        frames[role] = Frame(snapshots[role])
        if not frames[role] then
            return nil
        end
    end
    if frames.finish.observed and (frames.finish.elapsedSeconds ~= terminal.elapsedSeconds
        or frames.finish.observedAtServerSeconds ~= terminal.observedAtServerSeconds) then
        return nil
    end
    local loss ---@type JourneyRosterEpisodesObservedLoss|JourneyRosterEpisodesUnobserved
    if Known(episode.continuity) and episode.continuity == "complete" then
        loss = { observed = false }
    elseif Known(episode.continuity) and episode.continuity == "gap" and Known(episode.reason)
        and (episode.reason == "clock" or episode.reason == "uncertainty") then
        -- The reducer retained a loss reason, not a reliable loss clock.
        loss = { observed = true, reason = episode.reason, clock = { observed = false } }
    else
        return nil
    end
    return { provenance = ROSTER_PROVENANCE, episodeId = terminal.episodeId,
        groupKind = first.groupKind, cohort = cohort, frames = frames, loss = loss }
end

-- Strict raw DTO intake for the journal codec; this validates observations, never eligibility.
---@param value JourneyRosterEpisodesEvidence|JourneyRosterEpisodesUnobserved @Untrusted.
---@param terminal JourneyEncounterEpisodesPacket @The checked terminal packet that carries it.
---@return boolean valid
function owner.ValidateEvidence(value, terminal)
    ---@param object any
    ---@param fields string[]
    ---@return boolean exact @Whether the table has every one of the fields, readable, and nothing else.
    local function Shape(object, fields)
        if not Plain(object) then return false end
        local keys = {} ---@type table<string, true>
        for _, key in ipairs(fields) do keys[key] = true; if object[key] == nil then return false end end
        for key, child in pairs(object) do
            if not Known(key) or not Known(child) or not keys[key] then return false end
        end
        return true
    end
    if Shape(value, { "observed" }) and value.observed == false then return true end
    if not Shape(value, { "provenance", "episodeId", "groupKind", "cohort", "frames", "loss" })
        or value.provenance ~= ROSTER_PROVENANCE or value.episodeId ~= terminal.episodeId
        or (value.groupKind ~= "party" and value.groupKind ~= "raid") or not Plain(value.cohort)
        or not Shape(value.frames, ROSTER_FRAME_ROLES) then return false end
    local count, actor = #value.cohort, false
    if not Integer(count, MIN_GROUP_MEMBERS, value.groupKind == "party" and MAX_PARTY_MEMBERS or MAX_RAID_MEMBERS) then return false end
    for key in pairs(value.cohort) do if not Integer(key, 1, count) then return false end end
    for index, guid in ipairs(value.cohort) do
        if not PlayerGuid(guid) or index > 1 and value.cohort[index - 1] >= guid then return false end
        actor = actor or guid == terminal.guid
    end
    if not actor then return false end

    ---@param frame JourneyRosterEpisodesTimed @Untrusted.
    ---@return boolean
    local function Range(frame)
        return Integer(frame.observedAtServerSeconds, terminal.startedAtServerSeconds, terminal.observedAtServerSeconds)
            and Number(frame.elapsedSeconds) and frame.elapsedSeconds <= terminal.elapsedSeconds
    end
    local seen, present = {}, {} ---@type table<string, JourneyRosterEpisodesObservedFrame|false>, JourneyRosterEpisodesObservedFrame[]
    for _, role in ipairs(ROSTER_FRAME_ROLES) do
        local frame = value.frames[role]
        if Shape(frame, { "observed" }) and frame.observed == false then
            seen[role] = false
        elseif Shape(frame, { "observed", "observedAtServerSeconds", "elapsedSeconds", "aliveMask" })
            and frame.observed == true and Range(frame) and type(frame.aliveMask) == "string"
            and #frame.aliveMask == count and frame.aliveMask:match("^[01]+$") then
            seen[role], present[#present + 1] = frame, frame
        else return false end
    end

    ---@param left JourneyRosterEpisodesTimed
    ---@param right JourneyRosterEpisodesTimed
    ---@return boolean
    local function Before(left, right)
        return left.elapsedSeconds <= right.elapsedSeconds and left.observedAtServerSeconds <= right.observedAtServerSeconds
    end

    ---@param frame JourneyRosterEpisodesObservedFrame
    ---@return number living
    local function Living(frame)
        local _, countAlive = frame.aliveMask:gsub("1", "")
        return countAlive
    end
    local first, finish, firstLow, lowPoint = seen.first, seen.finish, seen.firstLow, seen.lowPoint
    local crossingFrom, crossing, recoveryFrom, recoveryThrough = seen.crossingFrom, seen.thresholdCrossing, seen.recoveryFrom, seen.recoveryThrough
    for _, frame in ipairs(present) do
        if first and not Before(first, frame) or finish and not Before(frame, finish)
            or lowPoint and Living(lowPoint) > Living(frame) then return false end
        for _, other in ipairs(present) do
            if frame.elapsedSeconds < other.elapsedSeconds and frame.observedAtServerSeconds > other.observedAtServerSeconds
                or frame.elapsedSeconds == other.elapsedSeconds and (frame.observedAtServerSeconds ~= other.observedAtServerSeconds
                    or frame.aliveMask ~= other.aliveMask) then return false end
        end
    end
    -- The first low point and the low point are set together, and so are the two crossing frames.
    if finish and (finish.elapsedSeconds ~= terminal.elapsedSeconds or finish.observedAtServerSeconds ~= terminal.observedAtServerSeconds)
        or (not firstLow) ~= (not lowPoint) or firstLow and not Before(firstLow, lowPoint --[[@as JourneyRosterEpisodesObservedFrame]])
        or (not crossingFrom) ~= (not crossing)
        or crossing and (not firstLow or not Before(firstLow, crossing) or not Before(crossingFrom --[[@as JourneyRosterEpisodesObservedFrame]], crossing)
            or Living(crossingFrom --[[@as JourneyRosterEpisodesObservedFrame]]) <= Living(crossing))
        or recoveryFrom and (not crossing or not Before(crossing, recoveryFrom) or Living(recoveryFrom) <= Living(crossing))
        or recoveryThrough and (not recoveryFrom or not Before(recoveryFrom, recoveryThrough)
            or not crossing or Living(recoveryThrough) <= Living(crossing)) then return false end
    local highestLow = max(firstLow and Living(firstLow) or 0, crossing and Living(crossing) or 0, lowPoint and Living(lowPoint) or 0)
    for _, role in ipairs({ "crossingFrom", "recoveryFrom", "recoveryThrough" }) do
        if seen[role] and Living(seen[role]) <= highestLow then return false end
    end
    local loss = value.loss
    if Shape(loss, { "observed" }) and loss.observed == false then return true end
    ---@type table<string, true>
    local reasons = { loading = true, ["source-ended"] = true, clock = true, overlap = true,
        ["encounter-mismatch"] = true, uncertainty = true, transport = true, duel = true }
    if not Shape(loss, { "observed", "reason", "clock" }) or loss.observed ~= true
        or type(loss.reason) ~= "string" or not reasons[loss.reason] then return false end
    return Shape(loss.clock, { "observed" }) and loss.clock.observed == false
        or Shape(loss.clock, { "observed", "observedAtServerSeconds", "elapsedSeconds" })
            and loss.clock.observed == true and Range(loss.clock)
end
