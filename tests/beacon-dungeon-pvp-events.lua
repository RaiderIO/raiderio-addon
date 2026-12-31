-- Run with Lua 5.1 and 5.4 from the addon root: lua5.1 tests/beacon-dungeon-pvp-events.lua
-- Loads the real beacon module with stubbed game APIs and checks the type 8 and 9 events it queues.
-- Indexing a secret errors in game.
local SECRET = setmetatable({}, { __index = function() error("indexed a secret value") end })
local queued, handlers = {}, {}
local now = 100
local own, pet = "Player-1-00000001", "Pet-0-1-1-1-1-1"
local instance = { "World", "none", 0, "", 0, 0, false, 0 }
local battlefieldWinner, matchWinner, arenaFaction, scoreInfo
local faction = "Horde"
local refuse = false

local function noop() end
local stub = setmetatable({}, { __index = function() return noop end, __call = function(self) return self end })

issecretvalue = function(value) return value == SECRET end
WOW_PROJECT_ID, WOW_PROJECT_MAINLINE = 2, 1
GetTime = function() return now end
GetServerTime = function() return 1792000000 + now end
GetBuildInfo = function() return "1.15.8", "1", "", 11508 end
UnitGUID = function(unit) return unit == "player" and own or unit == "pet" and pet or nil end
UnitFactionGroup = function() return faction end
UnitName = function(unit) return unit == "player" and "Me" or nil end
DUEL_WINNER_KNOCKOUT = "%1$s has defeated %2$s in a duel"
ERR_DUEL_CANCELLED = "Duel cancelled."
GetInstanceInfo = function() return unpack(instance) end
GetBattlefieldWinner = function() return battlefieldWinner end
GetBattlefieldArenaFaction = function() return arenaFaction end
C_PvP = {
    GetActiveMatchWinner = function() return matchWinner end,
    GetScoreInfoByPlayerGuid = function() return scoreInfo end,
}
local zone = 1460
C_Map = { GetBestMapForUnit = function() return zone end }
local timers = {}
C_Timer = {
    After = function(_, fn) table.insert(timers, fn) end,
    NewTicker = function() return stub end,
    NewTimer = function() return stub end,
}
CreateFrame = function() return stub end
hooksecurefunc = noop
ReloadUI = noop
unpack = unpack or table.unpack
format = string.format
floor, ceil, abs, min, max, random = math.floor, math.ceil, math.abs, math.min, math.max, math.random

local callback = {
    RegisterEvent = function(_, fn, ...)
        for _, event in ipairs({ ... }) do
            handlers[event] = handlers[event] or {}
            table.insert(handlers[event], fn)
        end
    end,
}
setmetatable(callback, { __index = function() return noop end })
local modules = { Callback = callback }
local ns = {
    NewModule = function(_, name) local module = {}; modules[name] = module; return module end,
    GetModule = function(_, name) return modules[name] or stub end,
    GetClientConfig = function() return { beaconConfigMarker = 4660 } end,
    -- The module reads this shared helper from ns.coreutil.
    coreutil = { issecretvalue = issecretvalue, ReloadUI = ReloadUI },
}
-- The module's helper factories (summary, debug, diagnostics) are out of scope here.
setmetatable(ns, { __index = function(_, key) if key:find("^Create") then return function() return stub end end end })
LibStub = function()
    return {
        Acquire = function()
            return setmetatable({
                QueueEvent = function(event)
                    if refuse then
                        return false, "transport queue full"
                    end
                    table.insert(queued, event)
                    return true
                end,
            }, { __index = function() return noop end })
        end,
    }
end

-- The shared validators always load before this file; the real ones are used.
assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
assert(loadfile("modules/beacon/beacon.lua"))("RaiderIO", ns)
local beacon = modules.ClientBeacon
local enabled, err = pcall(beacon.OnEnable, beacon)
assert(enabled, err)

local function fire(event, ...)
    for _, fn in ipairs(handlers[event] or {}) do
        fn(event, ...)
    end
end
local function take(eventType)
    local found = {}
    for _, event in ipairs(queued) do
        if event.type == eventType then
            table.insert(found, event)
        end
    end
    queued = {}
    return found
end
local function bytes(payload, first, last)
    return { payload:byte(first, last) }
end
local function same(a, b, label)
    assert(#a == #b, label)
    for i = 1, #a do
        assert(a[i] == b[i], label .. " byte " .. i .. ": " .. tostring(a[i]) .. " ~= " .. tostring(b[i]))
    end
end

-- A dungeon boss kill: token 0, kill phase, encounter 1234, map 389, difficulty 1, end group 5.
instance = { "Ragefire Chasm", "party", 1, "Normal", 5, 0, false, 389 }
fire("ENCOUNTER_START", 1234, "Taragaman", 1, 5)
fire("ENCOUNTER_END", 1234, "Taragaman", 1, 5, 1)
local dungeon = take(8)
assert(#dungeon == 1, "one dungeon kill")
same(bytes(dungeon[1].payload, 1, 11), { 0, 0, 1, 0x04, 0xd2, 0x01, 0x85, 1, 0, 5, 0 }, "dungeon payload")
assert(#dungeon[1].payload == 23, "payload carries the server time")
fire("ENCOUNTER_END", 1234, "Taragaman", 1, 5, 0)
fire("ENCOUNTER_END", 1234, "Taragaman", 1, 5, SECRET)
assert(#take(8) == 0, "a wipe or secret result sends nothing")

-- Killing blows: own or pet on a player; never a creature, a secret, or during a duel.
instance = { "Barrens", "none", 0, "", 0, 0, false, 1 }
zone = 1413
fire("PARTY_KILL", own, "Creature-0-1-1-1-1-1")
fire("PARTY_KILL", "Player-1-00000009", "Player-2-00000004")
fire("PARTY_KILL", SECRET, "Player-2-00000005")
fire("PARTY_KILL", own, SECRET)
assert(#take(9) == 0, "no beacon for a creature, another player's kill, or a secret")
fire("PARTY_KILL", own, "Player-2-00000002")
local kills = take(9)
assert(#kills == 1, "own killing blow on a player")
same(bytes(kills[1].payload, 1, 3), { 1, 0, 0 }, "outdoor kill has no instance map")
-- One kill beacon per zone per load: a burst cannot fill the event queue.
for index = 1, 12 do
    fire("PARTY_KILL", own, "Player-2-1000000" .. index)
end
assert(#take(9) == 0, "later killing blows in a zone that already sent one send nothing")
zone = 1414
fire("PARTY_KILL", pet, "Player-2-00000003")
assert(#take(9) == 1, "a pet's killing blow in a new zone sends one")
instance = { "Warsong Gulch", "pvp", 0, "", 10, 0, false, 489 }
zone = 1460
fire("PARTY_KILL", own, "Player-2-00000002")
same(bytes(take(9)[1].payload, 1, 3), { 1, 0x01, 0xe9 }, "battleground kill names its map")

-- A duel to the death can report its killing blow after DUEL_FINISHED, while the duel is still finishing.
zone = 1500
timers = {}
fire("DUEL_FINISHED")
fire("PARTY_KILL", own, "Player-2-00000006")
assert(#take(9) == 0, "a finishing duel's killing blow is not a PvP kill")
-- The unfought duel's wait ends; later killing blows count again.
now = now + 10
local due = timers
timers = {}
for _, fn in ipairs(due) do
    fn()
end
fire("PARTY_KILL", own, "Player-2-00000007")
assert(#take(9) == 1, "a killing blow after the duel window is a PvP kill")

-- A duel's result opens a quiet window for its late events; a killing blow inside it is still the duel's.
zone = 1501
fire("DUEL_FINISHED")
fire("CHAT_MSG_SYSTEM", "Me has defeated Rival in a duel")
assert(#take(4) == 1, "the result line ends the duel")
now = now + 2
fire("PARTY_KILL", own, "Player-2-00000008")
assert(#take(9) == 0, "a killing blow in the quiet window after a duel is not a PvP kill")
now = now + 10
fire("PARTY_KILL", own, "Player-2-00000008")
assert(#take(9) == 1, "a killing blow after the quiet window is a PvP kill")

-- An unanswered duel request hides kills only while the request can still be accepted.
zone = 1502
fire("DUEL_REQUESTED", "Rival")
fire("PARTY_KILL", own, "Player-2-00000009")
assert(#take(9) == 0, "a killing blow during a duel request is not a PvP kill")
now = now + 120
fire("PARTY_KILL", own, "Player-2-00000009")
assert(#take(9) == 1, "a request left unanswered no longer hides a PvP kill")
fire("CHAT_MSG_SYSTEM", "Duel cancelled.")
take(4)

-- A refused kill beacon leaves its zone open; a disable drops waiting beacons, so it reopens every zone.
zone = 1503
refuse = true
fire("PARTY_KILL", own, "Player-2-00000010")
refuse = false
fire("PARTY_KILL", own, "Player-2-00000010")
assert(#take(9) == 1, "a killing blow after a refused one in the same zone is sent")
beacon:OnDisable()
handlers = {}
assert(pcall(beacon.OnEnable, beacon))
fire("PARTY_KILL", own, "Player-2-00000010")
assert(#take(9) == 1, "a killing blow after the beacon was disabled and enabled again is sent")

-- A battleground result once per match seen unfinished; a reload after the end sends nothing.
battlefieldWinner = nil
fire("PLAYER_ENTERING_WORLD")
fire("UPDATE_BATTLEFIELD_SCORE")
assert(#take(9) == 0, "no result while the match runs")
battlefieldWinner = 0
fire("UPDATE_BATTLEFIELD_STATUS")
fire("UPDATE_BATTLEFIELD_SCORE")
local results = take(9)
assert(#results == 1, "one result per match")
same(bytes(results[1].payload, 1, 3), { 2, 0x01, 0xe9 }, "Horde won")
instance = { "Ashenvale", "none", 0, "", 0, 0, false, 1 }
fire("PLAYER_ENTERING_WORLD")
instance = { "Warsong Gulch", "pvp", 0, "", 10, 0, false, 489 }
battlefieldWinner = nil
fire("PLAYER_ENTERING_WORLD")
fire("PVP_MATCH_COMPLETE", 1)
same(bytes(take(9)[1].payload, 1, 3), { 3, 0x01, 0xe9 }, "the match-complete winner loses for Horde")
fire("PVP_MATCH_COMPLETE", 1)
assert(#take(9) == 0, "a repeated completion sends nothing")
-- The scoreboard names the team when the arena faction is unknown; a secret scoreboard row is not read.
local function rematch(winner)
    instance = { "Ashenvale", "none", 0, "", 0, 0, false, 1 }
    fire("PLAYER_ENTERING_WORLD")
    instance = { "Warsong Gulch", "pvp", 0, "", 10, 0, false, 489 }
    fire("PLAYER_ENTERING_WORLD")
    fire("PVP_MATCH_COMPLETE", winner)
    return take(9)
end
scoreInfo = { faction = 1 }
same(bytes(rematch(1)[1].payload, 1, 3), { 2, 0x01, 0xe9 }, "the scoreboard team won")
scoreInfo = SECRET
same(bytes(rematch(1)[1].payload, 1, 3), { 3, 0x01, 0xe9 }, "a secret scoreboard row falls back to the character faction")
scoreInfo = nil
battlefieldWinner = SECRET
matchWinner = SECRET
instance = { "Ashenvale", "none", 0, "", 0, 0, false, 1 }
fire("PLAYER_ENTERING_WORLD")
instance = { "Warsong Gulch", "pvp", 0, "", 10, 0, false, 489 }
fire("PLAYER_ENTERING_WORLD")
fire("PVP_MATCH_COMPLETE", SECRET)
assert(#take(9) == 0, "a secret winner sends nothing")

print("beacon dungeon and PvP events: ok")
