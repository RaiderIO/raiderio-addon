-- Run from the repository root with Lua 5.1 and 5.4. The money in the bags on a Journey heartbeat.
-- The game offers these as globals.
floor, ceil, abs, min, max, random = math.floor, math.ceil, math.abs, math.min, math.max, math.random
format = string.format
local function journal(protocol)
    local callbacks, registered = {}, {}
    local now = 1792000000
    local guid = "Player-123-00000001"
    local loot, target = {}, nil
    local money = 12500
    GetMoney = function() return money end
    CreateFrame = function() return {
        RegisterEvent = function(_, event) registered[event] = true end,
        RegisterUnitEvent = function(_, event) registered[event] = true end,
        UnregisterAllEvents = function() registered = {} end,
        SetScript = function(_, name, fn) callbacks[name] = fn end
    } end
    hooksecurefunc = function() end
    C_EventUtils = { IsEventValid = function() return true end }
    UnitGUID = function(unit)
        if unit == "target" then return target end
        return guid
    end
    UnitClass = function() return "Warrior", "WARRIOR", 1 end
    UnitRace = function() return "Orc", "ORC", 2 end
    UnitName = function() return "Traveler", "Doomhowl" end
    UnitLevel = function() return 20 end
    UnitXP = function() return 0 end
    UnitXPMax = function() return 1000 end
    GetServerTime = function() return now end
    GetTimePreciseSec = function() return now + 0.25 end
    GetTime = function() return now - 1791000000 end
    GetBuildInfo = function() return "1.60.1" end
    C_Map = { GetBestMapForUnit = function() return 1411 end }
    C_GameRules = { IsHardcoreActive = function() return false end }
    IsPlayerInWorld = function() return true end
    GetInstanceInfo = function() return "Outdoors", "none", 0, "", 0, false, false, 0 end
    RequestTimePlayed = function() end
    LOOT_ITEM_SELF = "You receive loot: %s."
    GetNumLootItems = function() return #loot end
    GetLootSlotLink = function(slot) return "|cffffffff|Hitem:" .. loot[slot].item .. ":0|h[Material]|h|r" end
    GetLootSourceInfo = function(slot) return loot[slot].source, 1 end
    local ns = {
        CLIENT_CONFIG = {
            enableJourneyMetadata = true, enableClientBeacon = true, enableJourneys = true,
            enableJourneyHeartbeats = true, journeyGatheringProtocol = protocol,
            beaconConfigMarker = 4660, journeyMetadataScope = { id = "12345678-1234-1234-1234-123456789abc" },
            journeyObservationProtocol = 2, journeySourceInstallId = "source-install",
        },
        -- As Forever's catalog: no gathering spells and no gathering capability, so a gather is never a fact.
        CLIENT_JOURNEY_CATALOG = {
            format = 3, revision = 5, levelCap = 60, game = "wowforever", clientVersions = { "1.60.1" },
            observationProtocol = 2, loadingScreenProtocol = 1,
            rules = {
                { key = "journal-started", source = "journal_started", values = { 0 }, kind = "started", once = "rule" },
            },
        },
        ClientBeacon = { Protocol = 8, QueueMessage = function() return true end, GetStatus = function() return { enabled = true, supported = true, width = 1 } end },
    }
    RaiderIO_Journeys, RaiderIO_JourneyExport = nil, nil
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
    local session = {}
    function session.advance(seconds)
        now = now + seconds
        callbacks.OnUpdate(nil, seconds)
    end
    function session.money(copper) money = copper end
    --- The world is left, as at a logout or a loading screen, when the client may answer a balance of none.
    function session.leave()
        money = 0
        event("PLAYER_LOGOUT")
    end
    --- Every sample's balance in time order, "-" for a sample that carries none.
    function session.balances()
        local samples = {}
        for index, heartbeat in ipairs(RaiderIO_Journeys.journals[guid].heartbeats or {}) do
            samples[index] = heartbeat.copper and tostring(heartbeat.copper) or "-"
        end
        return table.concat(samples, " ")
    end
    return session
end

local session = journal()
session.advance(61)
assert(session.balances() == "- -", "an older desktop still receives ordinary heartbeats without copper")
assert(journal(2).balances() == "-", "an unknown gathering protocol must not opt in")
assert(journal("1").balances() == "-", "a string must not opt in")

session = journal(1)
assert(session.balances() == "12500", "a session's first sample holds the balance: " .. session.balances())
session.advance(61)
assert(session.balances() == "12500 12500", "an unchanged balance is sent again, as a reading of its time: " .. session.balances())
session.money(9000)
session.advance(61)
assert(session.balances() == "12500 12500 9000", "a changed balance goes in the next sample: " .. session.balances())
session.money(0)
session.advance(61)
assert(session.balances() == "12500 12500 9000 0", "a balance of none is a balance: " .. session.balances())

-- A sample taken as the world is left carries no balance: the client may answer none for a full purse.
session = journal(1)
session.advance(61)
session.advance(2)
session.leave()
assert(session.balances() == "12500 12500 -", "the sample taken on leaving the world holds no balance: " .. session.balances())

print("journeys-gold: ok")
