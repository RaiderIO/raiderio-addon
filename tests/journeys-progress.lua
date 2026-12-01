-- Run from modules/journeys with Lua 5.1 and 5.4. Skill and reputation changes between Journey heartbeats.
local skills, factions, collapsed, byId

local function install(legacyReputation)
    C_SkillInfo = {
        GetNumSkillLines = function() return #skills end,
        GetSkillLineInfo = function(index)
            local line = skills[index]
            if line.header then return { isHeader = true, skillID = 0, rank = 0 } end
            if collapsed[line.id] then return { isHeader = true, skillID = 0, rank = 0 } end
            return { skillID = line.id, rank = line.rank, isHeader = false }
        end,
        GetSkillLineInfoByID = byId and function(id)
            for _, line in ipairs(skills) do
                if line.id == id then return { skillID = id, rank = line.rank } end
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
assert(loadfile("journeys-progress.lua"))("RaiderIO", ns)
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
        UnregisterAllEvents = function() registered = {} end,
        SetScript = function(_, name, fn) callbacks[name] = fn end
    } end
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
            QueueMessage = function(_, _, body, key) queued[#queued + 1] = body; return true end,
        },
    }
    RaiderIO_Journeys, RaiderIO_JourneyExport = saved, nil
    assert(loadfile("journeys.lua"))("RaiderIO", journalNs)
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

-- A reload within the carry window continues the saved baseline; one far later starts over.
local saved = RaiderIO_Journeys
skills[1].rank = 14
local reloaded = journal(1, saved, 1792000000 + 120)
beats = reloaded.heartbeats()
same(beats[#beats].skills, { { 43, 2, 14 } }, "a reload reports what changed since the last sample")

skills[1].rank = 20
local later = journal(1, saved, 1792000000 + 120 + progress.CARRY_SECONDS + 1)
beats = later.heartbeats()
assert(beats[#beats].skills == nil, "a stale baseline is not continued")

print("Journey progress: skill and reputation changes, collapsed lines, tiers, caps, protocol and reload passed")
