-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

---@class JourneyRosterReaderMember @One group member as the game reported it.
---@field public guid string
---@field public alive boolean
---@field public present true
---@field public connected true

---@class JourneyRosterReaderSnapshot : JourneyEncounterEpisodesClock @One complete read of the group, with the clocks read right after it.
---@field public groupKind "party"|"raid"
---@field public expectedMembers number @What the game counted, which is also the length of `members`.
---@field public members JourneyRosterReaderMember[] @In unit token order.

-- Native reads only. The roster episode owner validates identity, policy and continuity.
---@class JourneyRosterReader
local owner = {}
ns.JourneyRosterReader = owner
local MAX_INTEGER = 9007199254740991
local MIN_GROUP_MEMBERS, MAX_PARTY_MEMBERS, MAX_RAID_MEMBERS = 2, 5, 40

local Known = ns.validate.IsKnown
local GetNumber = ns.validate.GetNumber

--- Calls a game API that may be missing or may fail.
---@generic T
---@param fn? fun(...: any): T?
---@param ... any
---@return T? value @Nil when the API is missing, failed, or answered a secret value.
local function Read(fn, ...)
    if type(fn) ~= "function" then
        return nil
    end
    local ok, value = pcall(fn, ...)
    if ok and Known(value) then
        return value
    end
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

--- Reads the group once. The count and every GUID are read again at the end, so a roster that changed
--- during the read is refused.
---@return JourneyRosterReaderSnapshot? snapshot @Nil when anything was missing, secret or inconsistent.
function owner.Read()
    local raid, count = Read(IsInRaid), Read(GetNumGroupMembers)
    if type(raid) ~= "boolean" or not Integer(count, MIN_GROUP_MEMBERS, raid and MAX_RAID_MEMBERS or MAX_PARTY_MEMBERS) then
        return nil
    end
    local subgroup = not raid and Read(GetNumSubgroupMembers) or nil
    if not raid and (not Integer(subgroup, 1, MAX_PARTY_MEMBERS - 1) or subgroup + 1 ~= count) then
        return nil
    end
    local members, tokens, seen = {}, {}, {} ---@type JourneyRosterReaderMember[], string[], table<string, true>
    for index = 1, count do
        local token = raid and ("raid" .. index) or (index == 1 and "player" or "party" .. (index - 1))
        local guid, dead = Read(UnitGUID, token), Read(UnitIsDeadOrGhost, token)
        if type(guid) ~= "string" or #guid == 0 or seen[guid] or type(dead) ~= "boolean"
            or Read(UnitExists, token) ~= true or Read(UnitIsPlayer, token) ~= true
            or Read(UnitIsVisible, token) ~= true or Read(UnitIsConnected, token) ~= true then
            return nil
        end
        seen[guid], tokens[index] = true, token
        members[index] = { guid = guid, alive = not dead, present = true, connected = true }
    end
    if Read(IsInRaid) ~= raid or Read(GetNumGroupMembers) ~= count
        or not raid and Read(GetNumSubgroupMembers) ~= subgroup then
        return nil
    end
    for index, token in ipairs(tokens) do
        if Read(UnitGUID, token) ~= members[index].guid then
            return nil
        end
    end
    local precise, server = Read(GetTimePreciseSec), Read(GetServerTime)
    if not Number(precise) or not Integer(server, 1, MAX_INTEGER) then
        return nil
    end
    return { preciseSeconds = precise, serverSeconds = server, groupKind = raid and "raid" or "party",
        expectedMembers = count, members = members }
end
