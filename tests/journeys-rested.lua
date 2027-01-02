-- Run from modules/journeys with Lua 5.1 and 5.4. Rested experience on Journey heartbeats and logout snapshots.
-- The game offers these as globals.
floor, ceil, abs, min, max, random = math.floor, math.ceil, math.abs, math.min, math.max, math.random
format = string.format

local level, experienceMax, rested, resting, failing, wellRested, treeUnreadable
-- An unreadable pool is a secret value: the game function itself never raises.
local SECRET = {}
issecretvalue = function(value) return value == SECRET end
local protocol = 1

local function journal(heartbeats, saved)
    local callbacks, registered = {}, {}
    local now = 1792000000
    local guid = "Player-123-00000001"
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
    UnitLevel = function() return level end
    UnitXP = function() return 0 end
    UnitXPMax = function() return experienceMax end
    GetXPExhaustion = function()
        if failing then return SECRET end
        return rested
    end
    IsResting = function() return resting end
    C_Traits = {
        GetConfigIDByTreeID = function(treeId) return not treeUnreadable and treeId == 1188 and 7 or nil end,
        GetNodeInfo = function(configId, nodeId)
            if configId == 7 and nodeId == 110301 then return { activeRank = wellRested or 0 } end
        end,
    }
    GetServerTime = function() return now end
    GetTimePreciseSec = function() return now + 0.25 end
    GetBuildInfo = function() return "1.60.1" end
    C_Map = { GetBestMapForUnit = function() return 1411 end }
    C_GameRules = { IsHardcoreActive = function() return false end }
    IsPlayerInWorld = function() return true end
    GetInstanceInfo = function() return "Outdoors", "none", 0, "", 0, false, false, 0 end
    RequestTimePlayed = function() end
    local ns = {
        CLIENT_CONFIG = {
            enableJourneyMetadata = true, enableClientBeacon = true, enableJourneys = true,
            enableJourneyHeartbeats = heartbeats ~= false, journeyRestedProtocol = protocol,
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
        ClientBeacon = { Protocol = 8, QueueMessage = function() return true end, GetStatus = function() return { enabled = true, supported = true, width = 1 } end },
    }
    RaiderIO_Journeys, RaiderIO_JourneyExport = saved, nil
    -- The shared helpers always load before the journeys files.
    ns.coreutil = ns.coreutil or { issecretvalue = function(value) return type(issecretvalue) == "function" and issecretvalue(value) or false end,
        GetGlobal = function(_, name) return _G[name] end,
        FrameRegisterEvent = function(frame, event) return frame:RegisterEvent(event) ~= false end,
        FrameRegisterUnitEvent = function(frame, event, ...) return frame:RegisterUnitEvent(event, ...) ~= false end }
    assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
    assert(loadfile("modules/journeys/journeys.lua"))("RaiderIO", ns)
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
        event = event,
        elapse = function(seconds) now = now + seconds end,
        advance = function() now = now + 61; callbacks.OnUpdate(nil, 61) end,
        logout = function() event("PLAYER_LOGOUT") end,
        resting = function()
            local values = {}
            for index, heartbeat in ipairs(RaiderIO_Journeys.journals[guid].heartbeats) do
                local value = heartbeat.context.resting
                values[index] = value == nil and "-" or value and "resting" or "not"
            end
            return table.concat(values, " ")
        end,
        rested = function()
            local values = {}
            for index, heartbeat in ipairs(RaiderIO_Journeys.journals[guid].heartbeats) do
                values[index] = heartbeat.context.rested or "-"
            end
            return table.concat(values, " ")
        end,
        snapshot = function() return RaiderIO_Journeys.journals[guid].logoutSnapshot.context end,
        last = function()
            local heartbeats = RaiderIO_Journeys.journals[guid].heartbeats
            return heartbeats[#heartbeats].context
        end,
    }
end

level, experienceMax, rested, resting = 20, 1000, 574, true
local session = journal()
session.advance()
rested = 579
session.advance()
rested = 560
session.advance()
-- The game reports an empty pool as nil.
rested = nil
session.advance()
failing = true
session.advance()
failing = nil
session.advance()
rested = 2000
session.advance()
assert(session.rested() == "57 - - 56 0 - - 150",
    "a sample names rested experience first and when its hundredths of a level change: " .. session.rested())
assert(session.resting() == "resting - - resting resting - - resting",
    "each value says whether the character is resting")

-- No longer resting changes how fast the pool fills, so the unchanged value is sent again with the new state.
resting = false
session.advance()
assert(session.rested():sub(-7) == "150 150" and session.resting():sub(-11) == "resting not",
    "a change in resting resends the value: " .. session.rested() .. " / " .. session.resting())
resting = true

-- A level-up keeps an empty pool empty; the value is sent again so it is read at the new level.
rested, level = nil, 21
session.advance()
assert(session.rested():sub(-9) == "150 150 0", "an empty pool is named again: " .. session.rested())
level = 22
session.advance()
-- An unchanged value is repeated every 30 samples.
for _ = 1, 30 do session.advance() end
assert(session.rested():sub(-63) == "0 0 " .. string.rep("- ", 29) .. "0",
    "each level-up and a long quiet stretch resend the value: " .. session.rested())

-- A fractional pool is still a reading: it is sent as whole experience.
level, rested = 20, 574.6
session.event("UPDATE_EXHAUSTION")
session.logout()
local context = session.snapshot()
assert(context.restedExperience == 574 and context.resting == true, "a logout reads the exact pool and the resting state")

-- Both boundaries can already expose teardown values. The exact reading changes after the last heartbeat,
-- then a rest-area transition can happen within the forced heartbeat's one-second throttle.
for _, boundary in ipairs({ "PLAYER_LEAVING_WORLD", "LOADING_SCREEN_ENABLED", "PLAYER_LOGOUT" }) do
    rested, resting = 500, false
    session = journal()
    rested, resting = 579, true
    session.event("PLAYER_UPDATE_RESTING")
    rested = 582
    session.event("UPDATE_EXHAUSTION")
    session.elapse(2) -- The departure heartbeat is now due, even though the rest-area heartbeat was throttled.
    rested, resting = nil, false
    session.event(boundary)
    assert(session.rested() == "50 -" and session.resting() == "not -", boundary .. " sent teardown rest values")
    if boundary ~= "PLAYER_LOGOUT" then
        session.event("PLAYER_UPDATE_RESTING")
        session.logout()
    end
    context = session.snapshot()
    assert(context.resting == true and context.restedExperience == 582, boundary .. " lost the final in-world pool")
end

-- The two APIs may fail independently. A known flag survives an unreadable one, while a new
-- explicit flag is usable at logout with the last exact XP. A failed XP read never resends that pool.
rested, resting = 500, true
session = journal()
rested, resting = 582, nil
session.advance()
assert(session.last().rested == 58 and session.last().resting == true, "a temporary missing flag lost the inn")
failing, resting = true, false
session.advance()
assert(session.last().rested == nil and session.last().resting == nil, "a failed XP read repeated stale XP")
session.logout()
context = session.snapshot()
assert(context.restedExperience == 582 and context.resting == false, "independent XP and rest readings were lost")
failing = nil

-- UnitXP can disappear independently of the bar maximum and rest APIs. An inn transition and
-- its logout still carry the right denominator without reporting ordinary level progress.
for _, heartbeats in ipairs({ true, false }) do
    rested, resting = 500, false
    session = journal(heartbeats)
    session.elapse(2)
    UnitXP = function() return nil end
    rested, resting = 579, true
    session.event("PLAYER_UPDATE_RESTING")
    if heartbeats then
        local sample = session.last()
        assert(sample.rested == 57 and sample.resting == true and sample.experienceMax == 1000 and sample.experience == nil,
            "a missing UnitXP suppressed the inn heartbeat or fabricated ordinary XP")
    end
    rested, resting = nil, false
    session.logout()
    context = session.snapshot()
    assert(context.restedExperience == 579 and context.resting == true and context.experienceMax == 1000
        and context.experience == nil, "a missing UnitXP lost the inn snapshot or fabricated ordinary XP")
end

-- A different maximum at teardown still invalidates the cached pool even when ordinary XP is unreadable.
rested, resting = 579, true
session = journal()
UnitXP = function() return nil end
experienceMax = 1100
session.logout()
assert(session.snapshot().restedExperience == nil, "a missing UnitXP hid a changed bar at logout")
experienceMax = 1000

-- A new XP denominator invalidates both old fields even if a fresh flag is available.
rested, resting = 500, true
session = journal()
experienceMax, failing = 1100, true
session.advance()
session.logout()
assert(session.snapshot().restedExperience == nil and session.snapshot().resting == nil, "old pool crossed XP bars")
experienceMax, failing = 1000, nil

-- A real exit is equally important. Logout snapshots can run without heartbeat collection.
rested, resting = 579, true
session = journal(false)
rested, resting = nil, false
session.event("PLAYER_UPDATE_RESTING")
session.logout()
context = session.snapshot()
assert(context.resting == false and context.restedExperience == 0, "a real exit with an empty pool still counts")

-- Spending XP between two heartbeat samples is reflected in the offline starting amount.
rested, resting = 579, false
session = journal()
rested = 273
session.event("PLAYER_XP_UPDATE", "player")
rested = nil
session.logout()
assert(session.snapshot().restedExperience == 273, "XP consumption kept the previous pool")

-- Reload starts another journal; logging out during its initial loading screen cannot reuse the earlier pool.
rested, resting = 579, true
session = journal()
session.event("PLAYER_LOGIN")
session.logout()
assert(session.snapshot().restedExperience == nil, "an earlier login supplied the snapshot's pool")

-- A previous level's pool cannot be borrowed while the new level's XP is settling.
rested, resting = 579, true
session = journal()
session.event("PLAYER_LEVEL_UP", 21)
session.logout()
assert(session.snapshot().restedExperience == nil, "the old level's rest reading survived a level-up")

resting = nil
session = journal()
session.logout()
assert(session.snapshot().restedExperience == nil and session.snapshot().resting == nil,
    "an unreadable rest state leaves both out")

-- Three ranks of Well Rested: 12% faster and a 12% larger pool, so the value may pass one and a half levels.
level, experienceMax, rested, resting, wellRested = 20, 1000, 1650, true, 3
session = journal()
assert(session.last().rested == 165 and session.last().restedBonus == 12, "the bonus rides with the value")
rested = 5000
session.advance()
assert(session.last().rested == 168, "and raises the most a heartbeat reports: " .. tostring(session.last().rested))
-- Spending another point changes how fast the pool fills, so the unchanged value is sent again.
wellRested = 4
session.advance()
assert(session.last().rested == 174 and session.last().restedBonus == 16, "a new rank resends the value")
-- The tree can be unreadable as the character leaves; the rank read a moment ago still stands.
treeUnreadable = true
session.logout()
treeUnreadable = nil
assert(session.snapshot().restedBonus == 16, "a logout carries the bonus too")
wellRested = nil

-- Spending or refunding a point immediately before logout changes the cap and fill rate.
-- Temporarily losing the trait API or the XP API after the purchase cannot undo that reading.
for _, event in ipairs({ "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED", "CHARACTER_POINTS_CHANGED" }) do
    wellRested, rested, resting = 1, 575, true
    session = journal()
    wellRested, failing = 3, true
    session.event(event)
    C_Traits = nil
    session.advance()
    session.logout()
    assert(session.snapshot().restedBonus == 12 and session.snapshot().restedExperience == 575,
        event .. " lost a rank change before logout")
    failing = nil
    session = journal()
    wellRested = 0
    session.event(event)
    session.logout()
    assert(session.snapshot().restedBonus == nil, event .. " retained a refunded rank")
end
wellRested = nil

-- The level cap has no experience bar to rest.
level, resting = 60, false
session = journal()
session.logout()
assert(session.rested() == "-" and session.snapshot().restedExperience == nil, "nothing is read at the level cap")

-- A desktop that has not said it reads rested experience gets none of it: an older one rejects unknown keys.
level, rested, resting, protocol = 20, 574, true, nil
session = journal()
session.advance()
session.logout()
assert(session.rested() == "- -" and session.resting() == "- -", "no heartbeat carries it: " .. session.rested())
assert(session.snapshot().restedExperience == nil and session.snapshot().resting == nil, "nor does the logout")
protocol = 1

session = journal()
local withRest = RaiderIO_Journeys.journals["Player-123-00000001"].heartbeats[1]
assert(withRest.context.rested)
protocol = nil
session = journal(true, RaiderIO_Journeys)
assert(not RaiderIO_JourneyExport:find(withRest.id, 1, true), "older readers must not replay rested experience")
assert(RaiderIO_JourneyExport:find('"heartbeats"'), "ordinary heartbeats still pass")

print("Journey rested experience: heartbeat changes, empty and failed reads, logout snapshot and level cap passed")
