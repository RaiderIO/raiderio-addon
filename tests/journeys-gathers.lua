-- Run from the repository root with Lua 5.1 and 5.4. Each successful gather on a Journey heartbeat.
-- The game offers these as globals.
floor, ceil, abs, min, max, random = math.floor, math.ceil, math.abs, math.min, math.max, math.random
format = string.format
local HERB_GATHERING, MINING_SPELL, SKINNING_SPELL = 2366, 2575, 8613
local HERBALISM, MINING, SKINNING = 182, 186, 393
local SILVERLEAF, SWIFTTHISTLE, COPPER_ORE, LIGHT_LEATHER = 765, 2452, 2770, 2318
local SILVERLEAF_NODE, COPPER_VEIN, BOAR = 1617, 1731, 3098

local function journal(protocol, saved, overrides, revision)
    local sent = {}
    local callbacks, registered = {}, {}
    local now = 1792000000
    local guid = "Player-123-00000001"
    local loot, target, quality, exports = {}, nil, 1, 0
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
    C_Item = { GetItemInfo = function() return "Material", nil, quality end }
    local ns = {
        CLIENT_CONFIG = {
            enableJourneyMetadata = true, enableClientBeacon = true, enableJourneys = true,
            enableJourneyHeartbeats = true, journeyGatheringProtocol = protocol,
            beaconConfigMarker = 4660, journeyMetadataScope = { id = "12345678-1234-1234-1234-123456789abc" },
            journeyObservationProtocol = 2, journeySourceInstallId = "source-install",
        },
        -- As Forever's catalog: no gathering spells and no gathering capability, so a gather is never a fact.
        CLIENT_JOURNEY_CATALOG = {
            format = 3, revision = revision or 5, levelCap = 60, game = "wowforever", clientVersions = { "1.60.1" },
            observationProtocol = 2, loadingScreenProtocol = 1,
            rules = {
                { key = "journal-started", source = "journal_started", values = { 0 }, kind = "started", once = "rule" },
            },
        },
        ClientBeacon = {
            Protocol = 8,
            QueueMessage = function(_, _, body, _, _, receipt)
                if receipt and receipt.heartbeat then sent[#sent + 1] = body end
                return true
            end,
            GetStatus = function() return { enabled = true, supported = true, width = 1 } end,
        },
    }
    for key, value in pairs(overrides or {}) do ns.CLIENT_CONFIG[key] = value end
    RaiderIO_Journeys, RaiderIO_JourneyExport = saved, nil
    -- The shared helpers always load before the journeys files.
    ns.coreutil = ns.coreutil or { issecretvalue = function(value) return type(issecretvalue) == "function" and issecretvalue(value) or false end,
        GetGlobal = function(_, name) return _G[name] end,
        FrameRegisterEvent = function(frame, event) return frame:RegisterEvent(event) ~= false end,
        FrameRegisterUnitEvent = function(frame, event, ...) return frame:RegisterUnitEvent(event, ...) ~= false end }
    assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
    assert(loadfile("modules/journeys/journeys.lua"))("RaiderIO", ns)
    local export = ns.JourneyJournal.Export
    ns.JourneyJournal.Export = function(...)
        exports = exports + 1
        return export(...)
    end
    local function event(name, ...)
        assert(registered[name], "unregistered " .. name)
        callbacks.OnEvent(nil, name, ...)
    end
    event("PLAYER_LOGIN")
    if registered.PLAYER_ENTERING_WORLD then
        event("TIME_PLAYED_MSG", 4)
        event("PLAYER_ENTERING_WORLD", true, false)
        event("LOADING_SCREEN_DISABLED")
        callbacks.OnUpdate(nil, 0.01)
    end
    local session = { sent = sent }
    function session.advance(seconds)
        now = now + seconds
        callbacks.OnUpdate(nil, seconds)
    end
    function session.cast(spell) event("UNIT_SPELLCAST_START", "player", "Cast-1", spell) end
    function session.fail() event("UNIT_SPELLCAST_FAILED", "player", "Cast-1", HERB_GATHERING) end
    function session.open(source, ...)
        loot = {}
        for index, item in ipairs({ ... }) do loot[index] = { item = item, source = source } end
        event("LOOT_READY")
    end
    function session.receive(item)
        -- As Forever sends it: the sender is "Name Realm", and the owner's GUID is the twelfth argument.
        event("CHAT_MSG_LOOT", "You receive loot: |cffffffff|Hitem:" .. item .. ":0|h[Material]|h|r.",
            "Traveler Doomhowl", nil, nil, nil, nil, nil, nil, nil, nil, nil, guid)
    end
    --- A whole gather: the cast, the node's loot window and each material received.
    function session.gather(spell, source, ...)
        session.advance(2)
        session.cast(spell)
        session.advance(2)
        session.open(source, ...)
        for _, item in ipairs({ ... }) do session.receive(item) end
        event("LOOT_CLOSED")
    end
    function session.target(value) target = value end
    --- The quality the client answers for an item; nil while it has not loaded the item.
    function session.quality(value) quality = value end
    --- How many times the export was rebuilt.
    function session.exports() return exports end
    --- Every sample's gathers, as "skill:item:node" joined by "," within a sample and " " between samples.
    function session.gathers()
        local samples = {}
        for _, heartbeat in ipairs(RaiderIO_Journeys.journals[guid].heartbeats or {}) do
            if heartbeat.gathers then
                local rows = {}
                for index, gather in ipairs(heartbeat.gathers) do rows[index] = table.concat(gather, ":") end
                samples[#samples + 1] = table.concat(rows, ",")
            end
        end
        return table.concat(samples, " ")
    end
    function session.samples() return #(RaiderIO_Journeys.journals[guid].heartbeats or {}) end
    function session.records() return #(RaiderIO_Journeys.journals[guid].records or {}) end
    return session
end

--- A node's GUID: `spawn` tells two nodes of one kind apart.
local function node(entry, spawn) return "GameObject-0-4170-0-41-" .. entry .. "-00003C5C5" .. (spawn or "B") end

local session = journal(1)
local before, records = session.samples(), session.records()
session.gather(HERB_GATHERING, node(SILVERLEAF_NODE), SILVERLEAF, SWIFTTHISTLE)
assert(session.gathers() == "182:765:1617",
    "a node that gives two materials is one gather, named by the first: " .. session.gathers())
assert(session.samples() == before + 1, "a gather is sampled at once, so the sample holds its time and place")
assert(session.records() == records, "a catalog without the gathering capability makes no fact of a gather")

-- A vein is mined again and again: it is one node. Another vein of its kind is another.
session.gather(MINING_SPELL, node(COPPER_VEIN), COPPER_ORE)
before = session.samples()
session.gather(MINING_SPELL, node(COPPER_VEIN), COPPER_ORE)
assert(session.gathers() == "182:765:1617 186:2770:1731", "a vein struck twice is one node: " .. session.gathers())
assert(session.samples() == before + 1, "the second strike is still sampled: a point it gained is placed at the vein")
session.gather(MINING_SPELL, node(COPPER_VEIN, "C"), COPPER_ORE)
assert(session.gathers() == "182:765:1617 186:2770:1731 186:2770:1731", "a second vein counts: " .. session.gathers())

-- A failed cast gathers nothing, even when a loot window opens afterwards.
before = session.gathers()
session.advance(2)
session.cast(HERB_GATHERING)
session.fail()
session.open(node(SILVERLEAF_NODE), SILVERLEAF)
session.receive(SILVERLEAF)
assert(session.gathers() == before, "a failed cast is no gather")

-- Loot received without a gathering cast, such as from a chest, is no gather.
session.advance(90)
session.open(node(2843), SILVERLEAF)
session.receive(SILVERLEAF)
assert(session.gathers() == before, "loot alone is no gather")

-- The export holds only the size of the loot queue. Loot that no rule keeps leaves it as it was; an item the
-- client has not loaded yet waits in the queue, which the export must show.
local rebuilt = session.exports()
session.receive(SILVERLEAF)
assert(session.exports() == rebuilt, "loot that changes nothing does not rebuild the export")
session.quality(nil)
session.receive(SWIFTTHISTLE)
assert(session.exports() == rebuilt + 1, "an item waiting for its quality rebuilds the export once")
session.quality(1)

-- Skinning names the creature skinned.
local boar = "Creature-0-4170-0-41-" .. BOAR .. "-00003C5C5B"
session.target(boar)
session.gather(SKINNING_SPELL, boar, LIGHT_LEATHER)
assert(session.gathers():match(" 393:2318:3098$"), "skinning's node is the creature: " .. session.gathers())

-- Two gathers inside one second share the next sample, since a sample is taken at most once a second.
session = journal(1)
session.gather(HERB_GATHERING, node(SILVERLEAF_NODE, "E"), SILVERLEAF)
session.cast(HERB_GATHERING)
session.open(node(SILVERLEAF_NODE, "D"), SILVERLEAF)
session.receive(SILVERLEAF)
assert(session.gathers() == "182:765:1617", "the second waits for a sample: " .. session.gathers())
session.advance(61)
assert(session.gathers() == "182:765:1617 182:765:1617", "and goes in the next one: " .. session.gathers())
session.advance(61)
assert(session.gathers() == "182:765:1617 182:765:1617", "a gather is reported once")

-- Reload with an older desktop after recording a gather-only row and a copper-only row.
-- Both must wait, while ordinary rows on either side still reach both readers.
session = journal(1)
session.gather(HERB_GATHERING, node(SILVERLEAF_NODE), SILVERLEAF)
GetMoney = function() return 0 end
session.advance(61)
local rows = RaiderIO_Journeys.journals["Player-123-00000001"].heartbeats
local gather, balance = rows[2], rows[3]
assert(gather.gathers and not gather.copper and balance.copper == 0 and not balance.gathers)
for _, config in ipairs({
    { enableJourneyMetadata = false },
    { enableJourneys = false },
    { enableJourneyHeartbeats = false },
    { journeyObservationProtocol = 1 },
}) do
    local disabled = journal(1, RaiderIO_Journeys, config)
    assert(#disabled.sent == 0 and not RaiderIO_JourneyExport:find('"heartbeats"'), "a stray opt-in cannot enable replay")
end
session = journal(nil, RaiderIO_Journeys)
before = session.samples()
session.gather(MINING_SPELL, node(COPPER_VEIN), COPPER_ORE)
assert(session.samples() == before, "an old config does not trigger a gather sample")
session.advance(61)
local oldBeacon = table.concat(session.sent)
for _, output in ipairs({ oldBeacon, RaiderIO_JourneyExport }) do
    assert(not output:find('"gathers"') and not output:find('"copper"'), "extended rows must wait")
    assert(output:find(rows[1].id, 1, true) and output:find(rows[#rows].id, 1, true), "ordinary rows still pass")
end
assert(session.gathers() == "182:765:1617", "only the original gather stays in the journal")

session = journal(1, RaiderIO_Journeys)
session.advance(61)
for _, output in ipairs({ table.concat(session.sent), RaiderIO_JourneyExport }) do
    assert(output:find(gather.id, 1, true) and output:find('"gathers":[[182,765,1617]]', 1, true))
    assert(output:find(balance.id, 1, true) and output:find('"copper":0', 1, true))
end

-- A plain sample from a newer catalog passes the older schema but fails desktop admission.
GetMoney = nil
session = journal(1)
local future = RaiderIO_Journeys.journals["Player-123-00000001"].heartbeats[1]
session = journal(nil, RaiderIO_Journeys, nil, 4)
local compatible = RaiderIO_Journeys.journals["Player-123-00000001"].heartbeats[2]
for _, output in ipairs({ table.concat(session.sent), RaiderIO_JourneyExport }) do
    assert(not output:find(future.id, 1, true), "a newer catalog row must wait")
    assert(output:find(compatible.id, 1, true), "the next compatible row must still pass")
end
session = journal(1, RaiderIO_Journeys)
for _, output in ipairs({ table.concat(session.sent), RaiderIO_JourneyExport }) do
    assert(output:find(future.id, 1, true) and output:find(compatible.id, 1, true), "restore both catalog revisions")
end

print("journeys-gathers: ok")
