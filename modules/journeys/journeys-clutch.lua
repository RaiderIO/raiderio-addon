-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

---@class JourneyClutchEncounter @The encounter being watched, as it was when it started.
---@field public encounterId number
---@field public difficultyId number
---@field public instanceMapId number
---@field public groupSize number
---@field public groupKind "party"|"raid"
---@field public members table<string, true> @By player GUID.
---@field public criteria JourneyMemoryPolicySection @The `clutchVictory` section of the memory policy. Its limits are checked when they are read.

---@class JourneyClutchEvidence @A kill that the original group finished with few enough members alive.
---@field public groupKind "party"|"raid"
---@field public memberCount number
---@field public aliveCount number
---@field public instanceMapId number
---@field public difficultyId number
---@field public endedAtServerSeconds number

-- A clutch is a property of the original group at the confirmed kill. Unknown
-- roster members or a changed cohort cannot establish the finish condition.
---@class JourneyClutch
local owner = {}
ns.JourneyClutch = owner
local active ---@type JourneyClutchEncounter?

local Known = ns.validate.IsKnown

---@return JourneyRosterReaderSnapshot? snapshot @Nil when the roster reader could not read the group.
local function Snapshot()
    local value = ns.JourneyRosterReader.Read()
    return type(value) == "table" and value or nil
end

--- Forgets the encounter being watched.
function owner.Reset()
    active = nil
end

--- Takes `ENCOUNTER_START` and `ENCOUNTER_END` with their event arguments, which may be secret.
---@param event string
---@param encounterId? number
---@param difficultyId? number
---@param instanceMapId? number @From `GetInstanceInfo`.
---@param groupSize? number
---@param success? number @`1` for a kill. Only `ENCOUNTER_END` has it.
---@param criteria? JourneyMemoryPolicySection @The `clutchVictory` section. Only read at the start.
---@return JourneyClutchEvidence? evidence @Only for a kill that met the criteria with the starting group intact.
function owner.Observe(event, encounterId, difficultyId, instanceMapId, groupSize, success, criteria)
    local snapshot = Snapshot()
    if event == "ENCOUNTER_START" then
        active = nil
        if not snapshot or type(criteria) ~= "table" or not Known(encounterId) or not Known(difficultyId)
            or not Known(instanceMapId) or type(instanceMapId) ~= "number" or instanceMapId <= 0
            or not Known(groupSize) or type(encounterId) ~= "number"
            or type(difficultyId) ~= "number" or type(groupSize) ~= "number"
            or groupSize ~= snapshot.expectedMembers then return nil end
        active = { encounterId = encounterId, difficultyId = difficultyId, instanceMapId = instanceMapId, groupSize = groupSize,
            groupKind = snapshot.groupKind, members = {}, criteria = criteria }
        for _, member in ipairs(snapshot.members) do active.members[member.guid] = true end
        return nil
    end

    local started = active
    active = nil
    if event ~= "ENCOUNTER_END" or not Known(success) or success ~= 1 or not started or not snapshot
        or not Known(encounterId) or not Known(difficultyId) or not Known(instanceMapId) or not Known(groupSize)
        or encounterId ~= started.encounterId or difficultyId ~= started.difficultyId
        or instanceMapId ~= started.instanceMapId
        or groupSize ~= started.groupSize or snapshot.expectedMembers ~= started.groupSize
        or snapshot.groupKind ~= started.groupKind then return nil end
    local alive, count = 0, 0
    for _, member in ipairs(snapshot.members) do
        if not started.members[member.guid] or type(member.alive) ~= "boolean" then return nil end
        count = count + 1
        if member.alive then alive = alive + 1 end
    end
    if count ~= started.groupSize then return nil end
    local policy = started.criteria
    if started.groupKind == "party" then
        if type(policy.maximumLivingPartyMembers) ~= "number" or alive > policy.maximumLivingPartyMembers then return nil end
    elseif started.groupKind == "raid" then
        if type(policy.maximumLivingRaidMembers) ~= "number" or type(policy.maximumLivingRaidPercent) ~= "number"
            or alive > policy.maximumLivingRaidMembers or alive * 100 > count * policy.maximumLivingRaidPercent then return nil end
    else
        return nil
    end
    return { groupKind = started.groupKind, memberCount = count, aliveCount = alive,
        instanceMapId = started.instanceMapId, difficultyId = started.difficultyId,
        endedAtServerSeconds = snapshot.serverSeconds }
end
