-- Run from modules/journeys with Lua 5.1 and 5.4. Skill and reputation changes between Journey heartbeats.
-- The game offers these as globals.
floor, ceil, abs, min, max, random = math.floor, math.ceil, math.abs, math.min, math.max, math.random
format = string.format

local skills, factions, collapsed, byId

local function install(legacyReputation)
    C_SkillInfo = {
        GetNumSkillLines = function() return #skills end,
        GetSkillLineInfo = function(index)
            local line = skills[index]
            if line.missing then return nil end
            if line.header then return { isHeader = true, skillID = 0, rank = 0, maxRank = 0, skillLineCategoryID = 0 } end
            if collapsed[line.id] then return { isHeader = true, skillID = 0, rank = 0, maxRank = 0, skillLineCategoryID = 0 } end
            return {
                skillID = line.id, rank = line.rank, maxRank = 300, isHeader = line.subHeader == true,
                skillLineCategoryID = line.category or 6, parentSkillLineID = line.parent or 0,
            }
        end,
        GetSkillLineInfoByID = byId and function(id)
            for _, line in ipairs(skills) do
                if line.id == id then
                    local info = { skillID = id, rank = line.rank, skillLineCategoryID = line.category or 6 }
                    if line.noCategory then info.skillLineCategoryID = nil end
                    return info
                end
            end
        end or nil,
    }
    GetProfessions, GetProfessionInfo = nil, nil
    if legacyReputation then
        C_Reputation = nil
        GetNumFactions = function() return #factions end
        GetFactionInfo = function(index)
            local f = factions[index]
            return "Faction", "", 4, 0, 3000, f.standing, false, true, f.header == true, false, f.header ~= true,
                false, false, f.id
        end
        GetFactionInfoByID = function(id)
            for _, f in ipairs(factions) do
                if f.id == id then return "Faction", "", 4, 0, 3000, f.standing end
            end
        end
    else
        C_Reputation = {
            GetNumFactions = function() return #factions end,
            GetFactionDataByIndex = function(index)
                local f = factions[index]
                return { factionID = f.id, currentStanding = f.standing, isHeader = f.header == true }
            end,
            GetFactionDataByID = function(id)
                for _, f in ipairs(factions) do
                    if f.id == id then return { factionID = id, currentStanding = f.standing } end
                end
            end,
        }
    end
end

local ns = {}
-- The shared helpers always load before the journeys files.
ns.coreutil = ns.coreutil or { issecretvalue = function(value) return type(issecretvalue) == "function" and issecretvalue(value) or false end,
    GetGlobal = function(_, name) return _G[name] end,
    FrameRegisterEvent = function(frame, event) return frame:RegisterEvent(event) ~= false end,
    FrameRegisterUnitEvent = function(frame, event, ...) return frame:RegisterUnitEvent(event, ...) ~= false end }
assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
-- A minimal Util module: only what the file under test uses.
function ns:GetModule(name)
    assert(name == "Util", name)
    return { TableCount = function(_, tbl) local count = 0 for _ in pairs(tbl) do count = count + 1 end return count end }
end
assert(loadfile("modules/journeys/journeys-progress.lua"))("RaiderIO", ns)
local progress = ns.JourneyProgress

local function same(actual, expected, message)
    local function encode(value)
        if type(value) ~= "table" then return tostring(value) end
        local parts = {}
        for _, item in ipairs(value) do parts[#parts + 1] = encode(item) end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    assert(encode(actual) == encode(expected), message .. ": " .. encode(actual) .. " ~= " .. encode(expected))
end

for _, legacy in ipairs({ false, true }) do
    skills = { { header = true }, { id = 43, rank = 10 }, { id = 186, rank = 50 } }
    factions = { { id = 72, standing = 1000 }, { id = 1134, standing = 0, header = true } }
    collapsed, byId = {}, true
    install(legacy)

    -- The first sample is only a baseline.
    local s, r, baseline = progress.Sample(nil, 100)
    assert(s == nil and r == nil, "a first sample reports no change")
    assert(baseline.skills[43] == 10 and baseline.reputation[72] == 1000, "the first sample sets the baseline")
    assert(baseline.reputation[1134] == nil, "a header without standing is not a faction")

    -- Weapon and profession gains, a reputation loss, and a new line and faction that count from here.
    skills[2].rank, skills[3].rank = 13, 51
    skills[#skills + 1] = { id = 356, rank = 1 }
    factions[1].standing = 975
    factions[#factions + 1] = { id = 76, standing = 250 }
    s, r, baseline = progress.Sample(baseline, 160)
    same(s, { { 43, 3, 13 }, { 186, 1, 51 } }, "skill gains")
    same(r, { { 72, -25, 975 } }, "reputation changes")
    assert(baseline.skills[356] == 1 and baseline.reputation[76] == 250, "new lines join the baseline")
    assert(progress.ValidHeartbeat({ skills = s, reputation = r }), "the addon's own changes are valid")
end

-- A collapsed header hides a line from the scan; its ID read still reports it.
skills = { { id = 43, rank = 10 }, { id = 186, rank = 50 } }
factions = {}
collapsed, byId = {}, true
install(false)
local _, _, baseline = progress.Sample(nil, 100)
collapsed[186], skills[2].rank = true, 52
local s = progress.Sample(baseline, 160)
same(s, { { 186, 2, 52 } }, "a collapsed line is read by ID")

-- Without an ID read, a hidden line keeps its baseline and reports its gains once visible again.
collapsed, byId = {}, false
install(false)
_, _, baseline = progress.Sample(nil, 100)
collapsed[186], skills[2].rank = true, 55
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[186] == 52, "an unseen line keeps its baseline")
collapsed[186] = nil
s = progress.Sample(baseline, 220)
same(s, { { 186, 3, 55 } }, "a line seen again reports what it gained meanwhile")

-- An unlearned line leaves the baseline without a loss; relearned, it starts again.
byId = true
install(false)
_, _, baseline = progress.Sample(nil, 100)
table.remove(skills, 2)
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[186] == nil, "an unlearned line is dropped")

-- Forever tier lines report under their base line, by whichever rank is higher.
skills = { { id = 186, rank = 1 }, { id = 2946, rank = 70 } }
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
assert(baseline.skills[186] == 70 and baseline.skills[2946] == nil, "the tier rank is the base line's")
skills[2].rank, collapsed[2946] = 72, true
s = progress.Sample(baseline, 160, { [2946] = 186 })
same(s, { { 186, 2, 72 } }, "a hidden tier line is read by ID")

-- A tier line hidden and unreadable by ID leaves its base line's baseline alone: no reset, no false gain later.
skills = { { id = 186, rank = 1 }, { id = 2946, rank = 70 } }
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
local readById = C_SkillInfo.GetSkillLineInfoByID
C_SkillInfo.GetSkillLineInfoByID = function(id) if id == 2946 then error("unreadable") end return readById(id) end
collapsed[2946] = true
s, _, baseline = progress.Sample(baseline, 160, { [2946] = 186 })
assert(s == nil and baseline.skills[186] == 70, "an unreadable tier line keeps the base baseline")
C_SkillInfo.GetSkillLineInfoByID, collapsed[2946] = readById, nil
s = progress.Sample(baseline, 220, { [2946] = 186 })
assert(s == nil, "the tier line seen again reports no false gain")

-- Retail: a failed profession read keeps every baseline rather than unlearning them.
C_SkillInfo = nil
local retail = { 186, 75 }
GetProfessions = function() return 1, nil, nil, nil, nil end
GetProfessionInfo = function() return "Mining", 0, retail[2], 300, 0, 0, retail[1] end
_, _, baseline = progress.Sample(nil, 100)
assert(baseline.skills[186] == 75, "Retail professions are read by base line")
GetProfessions = function() error("unavailable") end
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[186] == 75, "a failed read keeps the baseline")
GetProfessions, retail[2] = function() return 1, nil, nil, nil, nil end, 77
s = progress.Sample(baseline, 220)
same(s, { { 186, 2, 77 } }, "gains made during the failed read are reported")
GetProfessions, GetProfessionInfo = nil, nil

-- A base line hidden on the first sample is read by ID, not taken from its lower tier line.
skills = { { id = 186, rank = 75 }, { id = 2946, rank = 70 } }
collapsed = { [186] = true }
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
assert(baseline.skills[186] == 75, "the hidden base line's own rank is the baseline")
collapsed = {}
s = progress.Sample(baseline, 160, { [2946] = 186 })
assert(s == nil, "expanding the header reports no false gain")

-- Only weapon, secondary and profession lines count; a line's own parent is its base; a ranked sub-header counts;
-- a row the client cannot describe is skipped rather than ending the read.
skills = {
    { id = 43, rank = 10 },
    { id = 2, rank = 1, category = 7 },
    { id = 40, rank = 50, category = 9 },
    { id = 2988, rank = 60, category = 9, parent = 40 },
    { id = 393, rank = 10, category = 11, subHeader = true },
    { missing = true },
}
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100)
assert(baseline.skills[2] == nil, "a class skill line is not counted")
assert(baseline.skills[40] == 60 and baseline.skills[2988] == nil, "a tier line reports under its parent")
assert(baseline.skills[393] == 10 and baseline.skills[43] == 10, "a ranked sub-header and the rest still count")
skills[2].rank, skills[4].rank, skills[5].rank = 5, 61, 12
s = progress.Sample(baseline, 160)
same(s, { { 40, 1, 61 }, { 393, 2, 12 } }, "gains on a parented tier line and a sub-header")

-- A parent-only tier line hidden by a collapsed header leaves its base line at the higher rank: no false gain later.
skills = { { id = 40, rank = 1, category = 9 }, { id = 2988, rank = 60, category = 9, parent = 40 } }
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100)
collapsed[2988] = true
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[40] == 60, "a lower read keeps the baseline")
collapsed = {}
s = progress.Sample(baseline, 220)
assert(s == nil, "the tier line seen again reports no false gain")

-- A missing row makes an ID read that finds nothing inconclusive, so a known line keeps its baseline.
skills = { { id = 43, rank = 10 }, { id = 186, rank = 50 } }
install(false)
_, _, baseline = progress.Sample(nil, 100)
local byIdRead = C_SkillInfo.GetSkillLineInfoByID
skills[2] = { missing = true }
C_SkillInfo.GetSkillLineInfoByID = function(id) if id ~= 186 then return byIdRead(id) end end
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[186] == 50, "a known line is not unlearned by a partial read")
C_SkillInfo.GetSkillLineInfoByID = byIdRead

-- A relearned line without a tier counts from its new rank.
skills = { { id = 186, rank = 300 } }
install(false)
_, _, baseline = progress.Sample(nil, 100)
skills[1].rank = 1
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[186] == 1, "a lower read of a line without a tier is its new baseline")
skills[1].rank = 5
same(progress.Sample(baseline, 220), { { 186, 4, 5 } }, "gains after a relearn count")

-- A missing row does not hide a base line whose catalog tier is simply unlearned.
skills = { { id = 186, rank = 50, category = 11 }, { missing = true } }
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
skills[1].rank = 60
same(progress.Sample(baseline, 160, { [2946] = 186 }), { { 186, 10, 60 } }, "an aliased base line still counts")

-- A hidden line read by ID counts only in a counted category.
skills = { { id = 2, rank = 1, category = 7 }, { id = 43, rank = 10 } }
install(false)
_, _, baseline = progress.Sample(nil, 100)
baseline.skills[2] = 1
collapsed, skills[1].rank = { [2] = true }, 5
s = progress.Sample(baseline, 160)
assert(s == nil, "a class skill read by ID is not counted")
collapsed = {}

-- A line the client lists with no maximum rank is not a skill to count.
skills = { { id = 43, rank = 10 } }
install(false)
local scan = C_SkillInfo.GetSkillLineInfo
C_SkillInfo.GetSkillLineInfo = function(index)
    local info = scan(index)
    info.maxRank = 0
    return info
end
C_SkillInfo.GetSkillLineInfoByID = nil
_, _, baseline = progress.Sample(nil, 100)
assert(baseline.skills[43] == nil, "a line with no maximum rank is left out")

-- A reputation row the client cannot describe is skipped, and the rest of the list still reads.
factions = { { id = 72, standing = 1000 }, { id = 76, standing = 250 } }
skills = {}
install(false)
local factionAt = C_Reputation.GetFactionDataByIndex
C_Reputation.GetFactionDataByIndex = function(index) if index == 1 then return nil end return factionAt(index) end
_, _, baseline = progress.Sample(nil, 100)
assert(baseline.reputation[76] == 250 and baseline.reputation[72] == nil, "an unreadable faction row is skipped")
C_Reputation.GetFactionDataByIndex = factionAt

-- A parent-only tier line hidden when the baseline was set is a baseline when first seen, not a gain.
skills = { { id = 40, rank = 1, category = 9 }, { id = 2988, rank = 60, category = 9, parent = 40 } }
collapsed = { [2988] = true }
install(false)
_, _, baseline = progress.Sample(nil, 100)
assert(baseline.skills[40] == 1, "the base line's own rank before its tier line is seen")
collapsed = {}
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.skills[40] == 60 and baseline.tiers[2988] == 40, "a tier line first seen is a baseline")
skills[2].rank = 62
same(progress.Sample(baseline, 220), { { 40, 2, 62 } }, "later tier gains count")

-- A learned tier line hidden by a missing row keeps its base line's baseline; the saved pair survives a reload.
local reloadedBaseline = baseline
assert(progress.ValidBaseline(reloadedBaseline), "a baseline with tier pairs is valid")
skills[2], skills[3] = { missing = true }, nil
local byIdTier = C_SkillInfo.GetSkillLineInfoByID
C_SkillInfo.GetSkillLineInfoByID = function(id) if id ~= 2988 then return byIdTier(id) end end
s, _, baseline = progress.Sample(reloadedBaseline, 280)
assert(s == nil and baseline.skills[40] == 60, "a missing row does not unlearn a learned tier line")
C_SkillInfo.GetSkillLineInfoByID = byIdTier

-- A tier line first seen while its base line cannot be read waits until the base can be re-baselined.
skills = { { id = 40, rank = 1, category = 9 }, { id = 2988, rank = 60, category = 9, parent = 40 } }
collapsed = { [2988] = true }
install(false)
_, _, baseline = progress.Sample(nil, 100)
collapsed, skills[1] = {}, { missing = true }
local readByIdBase = C_SkillInfo.GetSkillLineInfoByID
C_SkillInfo.GetSkillLineInfoByID = function(id) if id ~= 40 then return readByIdBase(id) end end
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.tiers[2988] == nil, "the tier line is not yet counted as learned")
C_SkillInfo.GetSkillLineInfoByID, skills[1] = readByIdBase, { id = 40, rank = 1, category = 9 }
s = progress.Sample(baseline, 220)
assert(s == nil, "once the base line is readable the tier line is a baseline, not a gain")

-- A tier line a full read finds unlearned is forgotten, so its return is a first sight, not a gain.
skills = { { id = 186, rank = 1, category = 11 }, { id = 2946, rank = 60, category = 11, parent = 186 } }
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100)
local scanTier = table.remove(skills, 2)
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.tiers[2946] == nil and baseline.skills[186] == 1, "an unlearned tier line is forgotten")
skills[2] = scanTier
s = progress.Sample(baseline, 220)
assert(s == nil, "the tier line seen again is a baseline")

-- With the tier pairs full, a tier line seen is still a baseline each time, never a gain.
skills = { { id = 186, rank = 1, category = 11 }, { id = 2946, rank = 60, category = 11, parent = 186 } }
collapsed = { [2946] = true }
install(false)
_, _, baseline = progress.Sample(nil, 100)
for id = 10000, 10255 do baseline.tiers[id] = 9999 end
local readByIdFull = C_SkillInfo.GetSkillLineInfoByID
C_SkillInfo.GetSkillLineInfoByID = function(id) if id >= 9999 then error("unreadable") end return readByIdFull(id) end
collapsed = {}
s, _, baseline = progress.Sample(baseline, 160)
assert(s == nil and baseline.tiers[2946] == nil, "a tier line past the cap is a baseline, not stored")
collapsed = { [2946] = true }
_, _, baseline = progress.Sample(baseline, 220)
collapsed = {}
assert(progress.Sample(baseline, 280) == nil, "seeing it again is still no gain")
C_SkillInfo.GetSkillLineInfoByID = readByIdFull

-- A tier line at rank 0 is not learned.
skills = { { id = 186, rank = 50, category = 11 }, { id = 2946, rank = 0, category = 11 } }
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
assert(baseline.tiers[2946] == nil, "a rank-0 tier line is not stored as learned")

-- A catalog alias wins over a line's own parent, and a line is never its own tier.
skills = { { id = 186, rank = 50, category = 11 }, { id = 2946, rank = 70, category = 11, parent = 999 },
    { id = 43, rank = 10, parent = 43 } }
install(false)
_, _, baseline = progress.Sample(nil, 100, { [2946] = 186 })
assert(baseline.skills[186] == 70 and baseline.skills[999] == nil, "the catalog alias decides the base line")
assert(baseline.skills[43] == 10 and baseline.tiers[43] == nil, "a line naming itself as parent is its own line")

-- A hidden line read by ID counts when the client leaves its category out.
skills = { { id = 43, rank = 10, noCategory = true } }
install(false)
_, _, baseline = progress.Sample(nil, 100)
collapsed, skills[1].rank = { [43] = true }, 12
same(progress.Sample(baseline, 160), { { 43, 2, 12 } }, "an ID read without a category counts")
collapsed = {}

-- Past the per-sample cap, the rest waits for the next sample.
skills = {}
for id = 1, 20 do skills[id] = { id = id, rank = 1 } end
collapsed = {}
install(false)
_, _, baseline = progress.Sample(nil, 100)
for id = 1, 20 do skills[id].rank = 2 end
s, _, baseline = progress.Sample(baseline, 160)
assert(#s == progress.MAX_SKILLS_PER_SAMPLE and s[16][1] == 16, "a sample carries at most the cap")
s = progress.Sample(baseline, 220)
assert(#s == 4 and s[1][1] == 17, "the rest goes in the next sample")

-- Validation mirrors the desktop.
assert(progress.ValidBaseline({ at = 1, tiers = { [5] = 200000000 } }), "any skill line ID is a valid base")
assert(not progress.ValidBaseline({ at = 1, tiers = { [40] = 40 } }), "a line cannot be its own tier")
assert(progress.ValidHeartbeat({}), "no progress is valid")
assert(not progress.ValidHeartbeat({ skills = {} }), "an empty list is omitted, not sent")
assert(not progress.ValidHeartbeat({ skills = { { 43, -1, 9 } } }), "skills report gains only")
assert(not progress.ValidHeartbeat({ skills = { { 43, 11, 10 } } }), "a skill cannot gain past zero")
assert(not progress.ValidHeartbeat({ skills = { { 186, 1, 2 }, { 43, 1, 2 } } }), "entries are sorted by ID")
assert(not progress.ValidHeartbeat({ reputation = { { 72, 0, 10 } } }), "an unchanged faction is not listed")
assert(progress.ValidBaseline({ at = 1, skills = { [43] = 10 }, reputation = { [72] = -500 } }), "a saved baseline")
assert(not progress.ValidBaseline({ at = 1, skills = { [43] = -1 } }), "a negative skill rank is not")

-- The journal sends changes only once the desktop reads them, and a reload continues the saved baseline.
local function journal(protocol, saved, start)
    local callbacks, registered = {}, {}
    local now = start or 1792000000
    local guid = "Player-123-00000001"
    local queued = {}
    CreateFrame = function() return {
        RegisterEvent = function(_, event) registered[event] = true end,
        RegisterUnitEvent = function(_, event) registered[event] = true end,
        UnregisterAllEvents = function() registered = {} end,
        SetScript = function(_, name, fn) callbacks[name] = fn end
    } end
    hooksecurefunc = function() end
    C_EventUtils = { IsEventValid = function() return true end }
    UnitGUID = function() return guid end
    UnitClass = function() return "Warrior", "WARRIOR", 1 end
    UnitRace = function() return "Orc", "ORC", 2 end
    UnitName = function() return "Traveler", "Doomhowl" end
    UnitLevel = function() return 10 end
    GetServerTime = function() return now end
    GetTimePreciseSec = function() return now + 0.25 end
    GetBuildInfo = function() return "1.60.1" end
    C_Map = { GetBestMapForUnit = function() return 1411 end }
    C_GameRules = { IsHardcoreActive = function() return false end }
    IsPlayerInWorld = function() return true end
    GetInstanceInfo = function() return "Outdoors", "none", 0, "", 0, false, false, 0 end
    RequestTimePlayed = function() end
    local journalNs = {
        JourneyProgress = progress,
        CLIENT_CONFIG = {
            enableJourneyMetadata = true, enableClientBeacon = true, enableJourneys = true,
            enableJourneyHeartbeats = true, journeyProgressProtocol = protocol,
            beaconConfigMarker = 4660, journeyMetadataScope = { id = "12345678-1234-1234-1234-123456789abc" },
            journeyObservationProtocol = 2, journeySourceInstallId = "source-install",
        },
        CLIENT_JOURNEY_CATALOG = {
            format = 3, revision = 5, levelCap = 60, game = "wowforever", clientVersions = { "1.60.1" },
            observationProtocol = 2, loadingScreenProtocol = 1,
            rules = {
                { key = "journal-started", source = "journal_started", values = { 0 }, kind = "started", once = "rule" },
            },
        },
        ClientBeacon = {
            Protocol = 8,
            GetStatus = function() return { enabled = true, supported = true, width = 1 } end,
            QueueMessage = function(_, _, body, key) queued[#queued + 1] = body; return true end,
        },
    }
    RaiderIO_Journeys, RaiderIO_JourneyExport = saved, nil
    -- The shared helpers always load before the journeys files.
    journalNs.coreutil = journalNs.coreutil or { issecretvalue = function(value) return type(issecretvalue) == "function" and issecretvalue(value) or false end,
        GetGlobal = function(_, name) return _G[name] end,
        FrameRegisterEvent = function(frame, event) return frame:RegisterEvent(event) ~= false end,
        FrameRegisterUnitEvent = function(frame, event, ...) return frame:RegisterUnitEvent(event, ...) ~= false end }
    assert(loadfile("modules/core/validate.lua"))("RaiderIO", journalNs)
    assert(loadfile("modules/journeys/journeys.lua"))("RaiderIO", journalNs)
    local function event(name, ...)
        assert(registered[name], "unregistered " .. name)
        callbacks.OnEvent(nil, name, ...)
    end
    event("PLAYER_LOGIN")
    event("TIME_PLAYED_MSG", 4)
    event("PLAYER_ENTERING_WORLD", true, false)
    event("LOADING_SCREEN_DISABLED")
    callbacks.OnUpdate(nil, 0.01)
    return {
        advance = function(seconds) now = now + seconds; callbacks.OnUpdate(nil, seconds) end,
        heartbeats = function() return RaiderIO_Journeys.journals[guid].heartbeats or {} end,
        state = function() return RaiderIO_Journeys.journals[guid] end,
        queued = queued,
    }
end

skills = { { id = 43, rank = 10 } }
factions = { { id = 72, standing = 1000 } }
collapsed, byId = {}, true
install(false)

local off = journal(nil)
skills[1].rank = 11
off.advance(61)
local beats = off.heartbeats()
assert(#beats == 2, "heartbeats are recorded without the protocol")
assert(beats[2].skills == nil and off.state().progress == nil, "no changes without the protocol")

skills[1].rank = 10
local on = journal(1)
skills[1].rank, factions[1].standing = 12, 1250
on.advance(61)
beats = on.heartbeats()
assert(beats[1].skills == nil, "a session's first sample is its baseline")
same(beats[2].skills, { { 43, 2, 12 } }, "the next sample lists skill gains")
same(beats[2].reputation, { { 72, 250, 1250 } }, "and reputation changes")
assert(on.queued[#on.queued]:find('"skills":[[43,2,12]]', 1, true), "the beacon envelope carries the tuples")

local sample = progress.Sample
skills[1].rank = 13
-- Changes the desktop would reject leave the sample and advance the baseline, so they are not sent again.
progress.Sample = function(baseline, at, aliases)
    local _, _, updated = sample(baseline, at, aliases)
    return { { 43, 0, 13 } }, nil, updated
end
on.advance(61)
beats = on.heartbeats()
assert(#beats == 3 and beats[3].skills == nil, "an invalid change list is dropped from the sample")
assert(on.state().progress.skills[43] == 13, "and the baseline still advances")
progress.Sample = sample

-- A reload within the carry window continues the saved baseline; one far later starts over.
local saved = RaiderIO_Journeys
skills[1].rank = 14
local reloaded = journal(1, saved, 1792000000 + 183)
beats = reloaded.heartbeats()
same(beats[#beats].skills, { { 43, 1, 14 } }, "a reload reports what changed since the last sample")

skills[1].rank = 20
local later = journal(1, saved, 1792000000 + 183 + progress.CARRY_SECONDS + 1)
beats = later.heartbeats()
assert(beats[#beats].skills == nil, "a stale baseline is not continued")

local older = journal(nil, saved)
older.advance(61)
for _, output in ipairs({ table.concat(older.queued), RaiderIO_JourneyExport }) do
    assert(not output:find('"skills"') and not output:find('"reputation"'), "old readers cannot replay progress")
    assert(output:find(beats[1].id, 1, true), "ordinary heartbeats still replay")
end

print("Journey progress: skill and reputation changes, collapsed lines, tiers, caps, protocol and reload passed")
