-- dependencies: validate, module, util

local ns = select(2, ...) ---@class ns @The addon namespace.
local util = ns:GetModule("Util") ---@type UtilModule

-- Skill and reputation progress between Journey heartbeats: each sample lists the lines whose value changed since
-- the previous one as { id, change, value }. Skills cover professions, secondary and weapon skills; reputation is a
-- faction's raw standing. A line or faction first seen is only a baseline, never a gain: neither the time it was
-- learned nor a new faction's starting standing is known.

---@alias JourneyProgressChange number[] @One changed line as { id, change, value }.

---@class JourneyProgressBaseline @A character's values at its last sample. A saved one may lack any of the tables.
---@field public at number @Server seconds of the sample.
---@field public skills? table<number, number> @Rank by skill line.
---@field public reputation? table<number, number> @Standing by faction.
---@field public tiers? table<number, number> @Tier line → base line, for each tier line seen learned.

---@class JourneyProgressSkillLine @What the skill APIs say of one line. Every field is checked before use.
---@field public skillID? number
---@field public rank? number
---@field public maxRank? number
---@field public skillLineCategoryID? number
---@field public parentSkillLineID? number

---@class JourneyProgressSkillAPI @`C_SkillInfo` on the clients that list skill lines.
---@field public GetNumSkillLines? fun(): number
---@field public GetSkillLineInfo? fun(index: number): JourneyProgressSkillLine?
---@field public GetSkillLineInfoByID? fun(id: number): JourneyProgressSkillLine?

---@class JourneyProgress
local owner = {}
ns.JourneyProgress = owner

-- Heartbeats share the beacon's envelope budget. A change past the cap stays unreported and goes in a later sample.
owner.MAX_SKILLS_PER_SAMPLE, owner.MAX_REPUTATION_PER_SAMPLE = 16, 32
-- A saved baseline continues only a reload or a quick relog. Older, it may predate play elsewhere, such as another
-- computer whose own heartbeats already reported those gains.
owner.CARRY_SECONDS = 180
local MAX_SKILLS, MAX_FACTIONS, MAX_SKILL_RANK, MAX_STANDING, MAX_ID = 256, 512, 65535, 100000000, 2147483647
-- SkillLine categories that count: weapon skills, secondary skills and professions. Class skills, armor and
-- languages are left out.
local SKILL_CATEGORIES = { [6] = true, [9] = true, [11] = true } ---@type table<number, boolean>


local Known = ns.validate.IsKnown

-- GetFactionInfo's ID is its fourteenth return, past the journal's eight-value Read.
local Read = ns.validate.ReadKnown

---@param value any @Untrusted.
---@param min number
---@param max number
---@return boolean @Whether `value` is a readable whole number from `min` to `max`.
---@guard value is number
local function Integer(value, min, max)
    return Known(value) and type(value) == "number" and value == floor(value) and value >= min and value <= max
end

---@param aliases? table<number, number> Forever tier line → the base line that reports its rank. A line's own
--- `parentSkillLineID` adds to these.
---@param known? table<number, number> The baseline's lines.
---@param learned? table<number, number> Tier lines seen learned before; a missing row hides them, not unlearns them.
---@return table<number, number>? ranks By skill line; nil when no API reads skills, and then the rest is nil too.
---@return table<number, boolean>? unseen Known lines this read could not see.
---@return table<number, number>? seen Tier line → base line for each tier line this read found learned.
---@return table<number, boolean>? absent Tier lines a full read found unlearned.
local function ReadSkills(aliases, known, learned)
    local ranks, unseen, tiers, absent = {}, {}, {}, {} ---@type table<number, number>, table<number, boolean>, table<number, number>, table<number, boolean>
    for tier, base in pairs(aliases or {}) do tiers[tier] = base end
    local api = type(C_SkillInfo) == "table" and C_SkillInfo or nil ---@type JourneyProgressSkillAPI?
    if api and type(api.GetNumSkillLines) == "function" and type(api.GetSkillLineInfo) == "function" then
        local count = Read(api.GetNumSkillLines)
        if not Integer(count, 0, MAX_SKILLS * 2) then return end
        local partial = false
        for index = 1, count do
            -- A row the client cannot describe is skipped: a known line is read by ID below.
            local info = Read(api.GetSkillLineInfo, index)
            if type(info) ~= "table" then partial = true end
            -- A ranked sub-header is a skill line too; a plain header has no ID or rank to report.
            if type(info) == "table" and Integer(info.skillID, 1, MAX_ID) and Integer(info.rank, 0, MAX_SKILL_RANK)
                and Integer(info.maxRank, 1, MAX_SKILL_RANK) and Integer(info.skillLineCategoryID, 1, MAX_ID)
                and SKILL_CATEGORIES[info.skillLineCategoryID] then
                local id, parent = info.skillID, info.parentSkillLineID
                ranks[id] = info.rank
                if Integer(parent, 1, MAX_ID) and parent ~= id and tiers[id] == nil then tiers[id] = parent end
            end
        end
        -- A collapsed header hides its lines from the index scan; read the ones already known by ID, and every tier
        -- line and its base line, which report one rank together.
        local wanted = {} ---@type table<number, boolean>
        for id in pairs(known or {}) do wanted[id] = true end
        for tier, base in pairs(tiers) do wanted[tier], wanted[base] = true, true end
        local byId = api.GetSkillLineInfoByID
        for id in pairs(wanted) do
            if ranks[id] == nil then
                if type(byId) == "function" then
                    local ok, info = pcall(byId, id)
                    if ok and Known(info) and type(info) == "table" and Integer(info.skillID, id, id)
                        and Integer(info.rank, 0, MAX_SKILL_RANK)
                        and (info.skillLineCategoryID == nil or Integer(info.skillLineCategoryID, 1, MAX_ID)
                            and SKILL_CATEGORIES[info.skillLineCategoryID]) then
                        ranks[id] = info.rank
                    elseif not ok or not Known(info) or info ~= nil
                        or partial and (known and known[id] ~= nil or learned and learned[id] ~= nil) then
                        -- With a row missing from the scan, an ID read that finds nothing does not prove unlearned.
                        unseen[id] = true
                    else
                        absent[id] = true
                    end
                elseif known and known[id] ~= nil then
                    -- A tier line shares its base line's header, so the base line's own entry stands for both.
                    unseen[id] = true
                end
            end
        end
    elseif type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
        -- A client without the skill list (retail had none before 12.1.7): only learned professions, by their base line.
        local professions = { pcall(GetProfessions) }
        if not professions[1] then return end
        for slot = 2, 7 do
            local index = professions[slot]
            if not Known(index) then return end
            if index ~= nil then
                local _, _, rank, _, _, _, line = Read(GetProfessionInfo, index)
                if not Integer(rank, 0, MAX_SKILL_RANK) or not Integer(line, 1, MAX_ID) then return end
                ranks[line] = rank
            end
        end
    else
        return
    end

    local seen = {} ---@type table<number, number>
    for tier, base in pairs(tiers) do
        local rank = ranks[tier]
        if rank ~= nil and rank > 0 then seen[tier] = base elseif rank == 0 then absent[tier] = true end
        if unseen[tier] then
            -- The base line's rank is unknown while its tier line cannot be read: it keeps its baseline.
            ranks[base], unseen[base] = nil, true
        elseif rank ~= nil and ranks[base] ~= nil and not unseen[base] then
            if rank > ranks[base] then ranks[base] = rank end
        elseif rank ~= nil and not unseen[base] then
            ranks[base] = rank
        end
        ranks[tier], unseen[tier] = nil, nil
    end
    return ranks, unseen, seen, absent
end

---@param info? FactionData
---@return number? standing
local function Standing(info)
    if type(info) == "table" and Integer(info.currentStanding, -MAX_STANDING, MAX_STANDING) then
        return info.currentStanding
    end
end

---@param known? table<number, number> The baseline's factions.
---@return table<number, number>? standings By faction; nil when no API reads reputation, and then the rest is nil too.
---@return table<number, boolean>? unseen Known factions this read could not see.
local function ReadReputation(known)
    local standings, unseen = {}, {} ---@type table<number, number>, table<number, boolean>
    local modern = type(C_Reputation) == "table" and type(C_Reputation.GetNumFactions) == "function"
        and type(C_Reputation.GetFactionDataByIndex) == "function"
    local count = Read(modern and C_Reputation.GetNumFactions or GetNumFactions)
    if not Integer(count, 0, MAX_FACTIONS * 2) then return end
    for index = 1, count do
        -- A row the client cannot describe is skipped: a known faction is read by ID below.
        local id, standing, header, hasRep ---@type number?, number?, boolean?, boolean?
        if modern then
            local info = Read(C_Reputation.GetFactionDataByIndex, index)
            if type(info) == "table" and Known(info.isHeader) and Known(info.isHeaderWithRep) then
                id, standing, header, hasRep = info.factionID, Standing(info), info.isHeader, info.isHeaderWithRep
            end
        else
            local _, _, _, _, _, barValue, _, _, isHeader, _, rep, _, _, factionId = Read(GetFactionInfo, index)
            id, standing, header, hasRep = factionId, barValue, isHeader, rep
        end
        if (not header or hasRep) and Integer(id, 1, MAX_ID) and Integer(standing, -MAX_STANDING, MAX_STANDING) then
            standings[id] = standing
        end
    end

    for id in pairs(known or {}) do
        if standings[id] == nil then
            local standing ---@type number?
            if type(C_Reputation) == "table" and type(C_Reputation.GetFactionDataByID) == "function" then
                standing = Standing(Read(C_Reputation.GetFactionDataByID, id))
            else
                standing = select(6, Read(GetFactionInfoByID, id))
            end
            if Integer(standing, -MAX_STANDING, MAX_STANDING) then
                standings[id] = standing
            else
                unseen[id] = true
            end
        end
    end
    return standings, unseen
end

---@param previous table<number, number> The baseline, updated in place to what this sample reports.
---@param values table<number, number>
---@param unseen table<number, boolean>
---@param limit number
---@param gainsOnly boolean
---@return JourneyProgressChange[]? changes By ID.
local function Diff(previous, values, unseen, limit, gainsOnly)
    local ids = {} ---@type number[]
    for id, value in pairs(values) do
        local before = previous[id]
        if before == nil or value ~= before then ids[#ids + 1] = id end
    end
    table.sort(ids)

    local changes = {} ---@type JourneyProgressChange[]
    for _, id in ipairs(ids) do
        local value, before = values[id], previous[id]
        if before == nil then
            previous[id] = value
        elseif gainsOnly and value < before then
            previous[id] = value
        elseif #changes < limit then
            changes[#changes + 1] = { id, value - before, value }
            previous[id] = value
        end
    end
    -- A line gone from a full read was unlearned; one this read could not see keeps its baseline.
    for id in pairs(previous) do
        if values[id] == nil and not unseen[id] then previous[id] = nil end
    end
    return #changes > 0 and changes or nil
end

---@param values any @Untrusted.
---@param count number @The most entries allowed.
---@param min number
---@param max number
---@return boolean
local function ValidValues(values, count, min, max)
    if type(values) ~= "table" or util:TableCount(values) > count then return false end
    for id, value in pairs(values) do
        if not Integer(id, 1, MAX_ID) or not Integer(value, min, max) then return false end
    end
    return true
end

---@param tiers any @Untrusted.
---@return boolean
local function ValidTiers(tiers)
    if not ValidValues(tiers, MAX_SKILLS, 1, MAX_ID) then return false end
    for tier, base in pairs(tiers) do
        if tier == base then return false end
    end
    return true
end

--- A saved baseline from this character's last sample.
---@param baseline any @Untrusted.
---@return boolean
---@guard baseline is JourneyProgressBaseline
function owner.ValidBaseline(baseline)
    return type(baseline) == "table" and Integer(baseline.at, 1, 9007199254740991)
        and (baseline.skills == nil or ValidValues(baseline.skills, MAX_SKILLS, 0, MAX_SKILL_RANK))
        and (baseline.reputation == nil or ValidValues(baseline.reputation, MAX_FACTIONS, -MAX_STANDING, MAX_STANDING))
        and (baseline.tiers == nil or ValidTiers(baseline.tiers))
end

--- Reads current values and lists what changed since `baseline`. The returned baseline replaces it only once the
--- sample that carries these changes is recorded.
---@param baseline? JourneyProgressBaseline nil starts a new baseline with no changes.
---@param at number Server seconds of the sample.
---@param aliases? table<number, number>
---@return JourneyProgressChange[]? skills, JourneyProgressChange[]? reputation, JourneyProgressBaseline nextBaseline
function owner.Sample(baseline, at, aliases)
    local updated = {
        at = at,
        skills = {}, ---@type table<number, number>
        reputation = {} ---@type table<number, number>
    }
    for id, value in pairs(baseline and baseline.skills or {}) do updated.skills[id] = value end
    for id, value in pairs(baseline and baseline.reputation or {}) do updated.reputation[id] = value end

    local skills, reputation ---@type JourneyProgressChange[]?, JourneyProgressChange[]?
    -- Tier lines seen learned are kept, so a later read that cannot see them still reads them by ID.
    local learned, tiers = {}, {} ---@type table<number, number>, table<number, number>
    updated.tiers = {} ---@type table<number, number>
    for tier, base in pairs(baseline and baseline.tiers or {}) do
        learned[tier], tiers[tier], updated.tiers[tier] = base, base, base
    end
    for tier, base in pairs(aliases or {}) do tiers[tier] = base end
    -- The four come together, or none does.
    local ranks, unseenSkills, seen, absent = ReadSkills(tiers, updated.skills, learned)
    if ranks and unseenSkills and seen and absent and util:TableCount(ranks) <= MAX_SKILLS then
        -- A tier line found unlearned is forgotten, so seeing it again is a first sight, not a gain.
        for tier in pairs(absent) do updated.tiers[tier] = nil end
        for tier, base in pairs(seen) do
            -- A tier line first seen (or under a new base) can lift its base line past the base's own rank: that is
            -- a baseline, not a gain. It counts as learned only once its base was readable to re-baseline.
            if learned[tier] ~= base and (ranks[base] ~= nil or updated.skills[base] == nil) then
                if ranks[base] ~= nil and updated.skills[base] ~= nil then updated.skills[base] = ranks[base] end
                -- Past the cap the pair is not kept, so its tier line is first seen, and a baseline, every time.
                if learned[tier] ~= nil or util:TableCount(updated.tiers) < MAX_SKILLS then updated.tiers[tier] = base end
            end
        end
        skills = Diff(updated.skills, ranks, unseenSkills, owner.MAX_SKILLS_PER_SAMPLE, true)
    end
    local standings, unseenFactions = ReadReputation(updated.reputation)
    if standings and unseenFactions and util:TableCount(standings) <= MAX_FACTIONS then
        reputation = Diff(updated.reputation, standings, unseenFactions, owner.MAX_REPUTATION_PER_SAMPLE, false)
    end
    return skills, reputation, updated
end

---@param changes any @Untrusted.
---@param limit number
---@param min number
---@param max number
---@param gainsOnly boolean
---@return boolean
local function ValidChanges(changes, limit, min, max, gainsOnly)
    if changes == nil then return true end
    if type(changes) ~= "table" or #changes < 1 or #changes > limit or util:TableCount(changes) ~= #changes then return false end
    local last = 0
    ---@param entry any[] @Untrusted.
    for _, entry in ipairs(changes) do
        if type(entry) ~= "table" or util:TableCount(entry) ~= 3 or #entry ~= 3 then return false end
        local id, change, value = entry[1], entry[2], entry[3]
        if not Integer(id, last + 1, MAX_ID) or not Integer(value, min, max)
            or not Integer(change, gainsOnly and 1 or -2 * max, 2 * max) or change == 0
            or not Integer(value - change, min, max) then
            return false
        end
        last = id
    end
    return true
end

--- Checks a heartbeat's progress fields as the desktop does.
---@param heartbeat table @Untrusted: only `skills` and `reputation` are read.
---@return boolean
function owner.ValidHeartbeat(heartbeat)
    return ValidChanges(heartbeat.skills, owner.MAX_SKILLS_PER_SAMPLE, 0, MAX_SKILL_RANK, true)
        and ValidChanges(heartbeat.reputation, owner.MAX_REPUTATION_PER_SAMPLE, -MAX_STANDING, MAX_STANDING, false)
end
