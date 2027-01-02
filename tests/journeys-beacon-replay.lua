-- Run from the addon root with Lua 5.1 (e.g. lua tests/journeys-beacon-replay.lua).
-- Loads the journeys files, the beacon and its packet transport against a fake game, fires every registered event,
-- script, hook and timer, and counts every error: those a pcall in our code caught (with the wrapped function and
-- the call site) and those that escaped to the dispatcher (which the Safety boundary would catch in game).
-- Without arguments it is a test: a sane game, a game that answers secrets, and a game that answers junk must all
-- run without a single error. A game API the addon starts to read needs a stand-in in the fake game below.
-- As a tool: lua tests/journeys-beacon-replay.lua <baseline|secret|fuzz> [seeds=20] [rounds=6], with the
-- REPLAY_* environment variables read below (coverage, pcall sites, line ranges, junk odds).
-- Limits of Lua 5.1: `secret == plain`, `if secret then` and a secret used as a table key cannot be made to
-- raise here. Ordering, arithmetic, concatenation, indexing, calling and length on a secret do raise.
local TEST = arg[1] == nil
local MODE, SEEDS, ROUNDS = arg[1] or "baseline", tonumber(arg[2]) or 20, tonumber(arg[3]) or 6
local ODDS = tonumber(os.getenv("REPLAY_ODDS")) or 3 -- in fuzz mode, a known API answers junk once in this many calls
local realPcall, realType, realUnpack, realError = pcall, type, unpack, error
local G = _G

local FILES = {
    "db/db_client_journey_catalog.lua", "db/db_client_journey_receipts.lua",
    "modules/journeys/journeys-memory-policy.lua", "modules/journeys/journeys-evidence.lua",
    "modules/journeys/journeys-erasure.lua", "modules/journeys/journeys-group-loot.lua",
    "modules/journeys/journeys-boss-attempts.lua", "modules/journeys/journeys-kills.lua",
    "modules/journeys/journeys-progress.lua", "modules/journeys/journeys.lua", "modules/journeys/journeys-doll.lua",
    "modules/journeys/journeys-close-call-episodes.lua", "modules/journeys/journeys-encounter-episodes.lua",
    "modules/journeys/journeys-roster-episodes.lua", "modules/journeys/journeys-roster-reader.lua",
    "modules/journeys/journeys-clutch.lua", "modules/journeys/journeys-memory-observation.lua",
    "modules/journeys/journeys-encounter-adapter.lua", "modules/journeys/journeys-roaming-threat.lua",
    "modules/journeys/journeys-evidence-probe.lua",
}

-- Secrets: one per underlying type, so that `type(secret)` answers like the game does.
local secretKind = setmetatable({}, { __mode = "k" })
local function Refuse() realError("SECRET value used", 2) end
local secretMeta = {
    __lt = Refuse, __le = Refuse, __add = Refuse, __sub = Refuse, __mul = Refuse, __div = Refuse, __mod = Refuse,
    __pow = Refuse, __unm = Refuse, __concat = Refuse, __len = Refuse, __index = Refuse, __newindex = Refuse,
    __call = Refuse, __eq = Refuse, __tostring = function() return "<secret>" end,
}
local SECRETS = {}
for _, kind in ipairs({ "number", "string", "boolean", "table" }) do
    local secret = setmetatable({}, secretMeta)
    secretKind[secret] = kind
    SECRETS[#SECRETS + 1] = secret
end
local function IsSecret(value) return realType(value) == "table" and secretKind[value] ~= nil end
function G.type(value) return IsSecret(value) and secretKind[value] or realType(value) end
G.issecretvalue = IsSecret
-- The string library would otherwise report a table instead of raising like a secret does.
for _, name in ipairs({ "tonumber" }) do
    local real = G[name]
    G[name] = function(value, ...) if IsSecret(value) then realError("SECRET value used", 2) end return real(value, ...) end
end

-- Findings.
local caught, escaped, order = {}, {}, {}
local stubs = setmetatable({}, { __mode = "k" }) -- functions of the fake game
local context = "load"
local function Where(level)
    local info = debug.getinfo(level, "Sl")
    return info and (info.short_src:gsub("^.*[/\\]", "") .. ":" .. (info.currentline or 0)) or "?"
end
local function Note(bucket, key, message)
    local entry = bucket[key]
    if not entry then entry = { count = 0, message = tostring(message), context = context }; bucket[key] = entry; order[#order + 1] = { bucket, key } end
    entry.count = entry.count + 1
end
function G.pcall(fn, ...)
    local results = { realPcall(fn, ...) }
    if not results[1] then
        local what
        if realType(fn) ~= "function" then what = "not a function"
        elseif stubs[fn] then what = "game API"
        else
            local info = debug.getinfo(fn, "S")
            what = info.what == "C" and "C function" or (info.short_src:gsub("^.*[/\\]", "") .. ":" .. info.linedefined)
        end
        Note(caught, Where(3) .. " wraps " .. what, results[2])
    end
    return realUnpack(results, 1, table.maxn(results))
end
local function Dispatch(label, fn, ...)
    context = label
    -- A watchdog: one dispatch that runs for tens of millions of instructions is a loop that does not end.
    if not os.getenv("REPLAY_COVERAGE") then debug.sethook(function() realError("WATCHDOG: dispatch did not finish", 2) end, "", 2000000000) end
    local args, count = { ... }, select("#", ...)
    local ok, issue = xpcall(function() return fn(realUnpack(args, 1, count)) end, function(message)
        return tostring(message) .. "\n" .. debug.traceback("", 2):gsub("\n[^\n]*replay%.lua[^\n]*", ""):sub(1, 700)
    end)
    if not ok then Note(escaped, tostring(issue):match("^[^\n]*"), issue) end
end

-- Values the fake game hands out.
local rng = 1
local function Random(n) rng = (rng * 1103515245 + 12345) % 2147483648; return rng % n + 1 end
local PLAIN = { 0, 1, 2, 60, 1.5, -1, "", "x", "Player-123-00000001", "Creature-0-1-2-3-12345-0000000001", true, false, {}, { 1, 2 }, { name = "x", id = 1 } }
local function Junk()
    if MODE == "secret" then return SECRETS[Random(#SECRETS)] end
    local pick = Random(#PLAIN + #SECRETS + 2)
    if pick <= #PLAIN then return PLAIN[pick] end
    if pick <= #PLAIN + #SECRETS then return SECRETS[pick - #PLAIN] end
    return nil
end
local function JunkList(count)
    local list = {}
    for index = 1, count do list[index] = Junk() end
    return realUnpack(list, 1, count)
end
-- A realistic answer, or junk in the secret and fuzz modes (always in `secret`, one time in three in `fuzz`).
local function Real(...)
    if MODE == "baseline" or (MODE == "fuzz" and Random(ODDS) ~= 1) then return ... end
    return JunkList(math.max(select("#", ...), 1))
end
local function Stub(fn) stubs[fn] = true; return fn end
-- The clocks stay sane unless REPLAY_CLOCKS=hostile: the game never answers them with anything but a number.
local function Clock(value) if os.getenv("REPLAY_CLOCKS") == "hostile" then return Real(value) end return value end

local clock, frames, hooks, timers, events = 1000, {}, {}, {}, {}
local health, inEncounter, dead, inCombat, where
local version = "1.60.1"
local known = {
    GetTime = function() clock = clock + 0.01; return Clock(clock) end,
    GetTimePreciseSec = function() clock = clock + 0.01; return Clock(clock) end,
    GetServerTime = function() return Clock(1794000000 + math.floor(clock)) end,
    time = function() return Clock(1794000000 + math.floor(clock)) end,
    GetBuildInfo = function() return Real(version, "70888", "Dec 1 2026", 16001) end,
    UnitGUID = function(unit)
        local member = realType(unit) == "string" and unit:match("^party(%d)$")
        return Real(unit == "player" and "Player-123-00000001" or member and ("Player-123-0000000" .. (member + 1)) or "Creature-0-1-2-3-12345-0000000001")
    end,
    UnitIsVisible = function() return Real(true) end,
    UnitIsConnected = function() return Real(true) end,
    UnitHealth = function() health = health or 1000; return Real(health) end,
    UnitHealthMax = function() return Real(1000) end,
    C_InstanceEncounter = { IsEncounterInProgress = function() return Real(inEncounter == true) end },
    C_UnitAuras = { GetAuraDataByIndex = function(_, index) if index == 1 then return Real({ spellId = 1459 }) end end },
    C_SummonInfo = { ConfirmSummon = function() end, GetSummonConfirmTimeLeft = function() return Real(0) end,
        GetSummonConfirmSummoner = function() return nil end, GetSummonConfirmAreaName = function() return nil end },
    C_SpecializationInfo = { GetActiveSpecGroup = function() return Real(1) end },
    GetDuelerInfo = function() return nil end,
    IsSpellKnown = function() return Real(false) end,
    IsResting = function() return Real(false) end,
    GetXPExhaustion = function() return Real(250) end,
    GetRealZoneText = function() return Real(where == "none" and "Durotar" or "The Deadmines") end,
    UnitName = function() return Real("Traveler", "Doomhowl") end,
    UnitFullName = function() return Real("Traveler", "Doomhowl") end,
    UnitClass = function() return Real("Warrior", "WARRIOR", 1) end,
    UnitRace = function() return Real("Orc", "Orc", 2) end,
    UnitLevel = function(unit) return Real(unit == "target" and 35 or 30) end,
    UnitXP = function() return Real(100 + math.floor(clock / 20) % 800) end,
    UnitXPMax = function() return Real(1000) end,
    UnitExists = function() return Real(true) end,
    UnitIsPlayer = function(unit) return Real(unit == "player" or (realType(unit) == "string" and unit:find("^party") ~= nil)) end,
    UnitIsDeadOrGhost = function(unit) return Real(unit == "player" and dead == true) end,
    UnitAffectingCombat = function() return Real(inCombat == true) end,
    IsInRaid = function() return Real(false) end,
    IsPlayerInWorld = function() return Real(true) end,
    GetNumGroupMembers = function() return Real(3) end,
    GetNumSubgroupMembers = function() return Real(2) end,
    GetPhysicalScreenSize = function() return Real(1920, 1080) end,
    GetInstanceInfo = function()
        if where == "none" then return Real("Azeroth", "none", 0, "", 0, 0, false, 0) end
        if where == "raid" then return Real("Molten Core", "raid", 9, "40 Player", 40, 0, false, 409) end
        return Real("Deadmines", "party", 1, "Normal", 5, 0, false, 36)
    end,
    hooksecurefunc = function(a, b, c) hooks[#hooks + 1] = c or b end,
    CreateFrame = function()
        local frame = { scripts = {}, registered = {} }
        function frame:SetScript(name, fn) self.scripts[name] = fn end
        function frame:GetScript(name) return self.scripts[name] end
        function frame:RegisterEvent(event) self.registered[event] = true; events[event] = true; return true end
        function frame:RegisterUnitEvent(event) self.registered[event] = true; events[event] = true; return true end
        function frame:UnregisterEvent(event) self.registered[event] = nil; return true end
        function frame:UnregisterAllEvents() self.registered = {} end
        function frame:IsEventRegistered(event) return self.registered[event] == true end
        function frame:Show() end
        function frame:Hide() end
        for _, method in pairs(frame) do if realType(method) == "function" then stubs[method] = true end end
        -- Any other widget method does nothing; a Create* method makes another such widget.
        local function Widget()
            return setmetatable({}, { __index = function(self, key)
                local fn = realType(key) == "string" and key:find("^Create") and Stub(function() return Widget() end) or Stub(function() end)
                rawset(self, key, fn)
                return fn
            end })
        end
        setmetatable(frame, getmetatable(Widget()))
        frames[#frames + 1] = frame
        return frame
    end,
}
local namespaces = {
    C_EventUtils = { IsEventValid = function() return true end },
    -- A zone, so that time and experience are measured there.
    C_Map = {
        GetBestMapForUnit = function() return Real(where == "none" and 1411 or 1581) end,
        GetMapInfo = function(id) return Real({ mapID = id, name = "Zone " .. tostring(id), mapType = 3, parentMapID = 1414 }) end,
    },
    -- Skills and standings that rise as the session goes on, so heartbeats have changes to report.
    C_SkillInfo = {
        GetNumSkillLines = function() return Real(3) end,
        GetSkillLineInfo = function(index) return Real({ skillID = 100 + index, rank = math.floor(clock / 40) % 300, maxRank = 300, skillLineCategoryID = 11 }) end,
        GetSkillLineInfoByID = function(id) return Real({ skillID = id, rank = math.floor(clock / 40) % 300, maxRank = 300, skillLineCategoryID = 11 }) end,
    },
    C_Reputation = {
        GetNumFactions = function() return Real(2) end,
        GetFactionDataByIndex = function(index) return Real({ factionID = 70 + index, currentStanding = math.floor(clock / 15), isHeader = false, isHeaderWithRep = false, name = "Faction" }) end,
        GetFactionDataByID = function(id) return Real({ factionID = id, currentStanding = math.floor(clock / 15), isHeader = false, isHeaderWithRep = false, name = "Faction" }) end,
    },
    C_Timer = {
        After = function(_, fn) timers[#timers + 1] = fn end,
        NewTicker = function(_, fn) timers[#timers + 1] = fn; return { Cancel = function() end } end,
    },
}
for name, fn in pairs(known) do G[name] = Stub(fn) end
G.floor, G.ceil, G.abs, G.min, G.max, G.random, G.format = math.floor, math.ceil, math.abs, math.min, math.max, math.random, string.format
G.strsplit = function(separator, text) local out = {}; for part in (text .. separator):gmatch("(.-)%" .. separator) do out[#out + 1] = part end; return realUnpack(out) end
G.UNKNOWNOBJECT, G.WHO_LIST_FORMAT, G.WHO_LIST_GUILD_FORMAT = "Unknown", "|Hplayer:%s|h[%s]|h: Level %d %s %s - %s", "|Hplayer:%s|h[%s]|h: Level %d %s %s <%s> - %s"
G.wipe = function(t) for key in pairs(t) do t[key] = nil end return t end
G.tinsert, G.tremove, G.strmatch, G.strfind, G.strsub, G.strlen = table.insert, table.remove, string.match, string.find, string.sub, string.len
-- Bit operations by byte tables: the transport's checksums call these millions of times.
local and8, or8, xor8 = {}, {}, {}
for x = 0, 255 do
    for y = 0, 255 do
        local r1, r2, r3, p, i, j = 0, 0, 0, 1, x, y
        for _ = 1, 8 do
            local m, n = i % 2, j % 2
            if m == 1 and n == 1 then r1 = r1 + p end
            if m == 1 or n == 1 then r2 = r2 + p end
            if m ~= n then r3 = r3 + p end
            i, j, p = (i - m) / 2, (j - n) / 2, p * 2
        end
        and8[x * 256 + y], or8[x * 256 + y], xor8[x * 256 + y] = r1, r2, r3
    end
end
local function Bytes(map)
    return function(a, b)
        a, b = a % 4294967296, b % 4294967296
        local a0, b0 = a % 256, b % 256; a, b = (a - a0) / 256, (b - b0) / 256
        local a1, b1 = a % 256, b % 256; a, b = (a - a1) / 256, (b - b1) / 256
        local a2, b2 = a % 256, b % 256; a, b = (a - a2) / 256, (b - b2) / 256
        return map[a0 * 256 + b0] + map[a1 * 256 + b1] * 256 + map[a2 * 256 + b2] * 65536 + map[a * 256 + b] * 16777216
    end
end
G.bit = {
    band = Bytes(and8), bor = Bytes(or8), bxor = Bytes(xor8),
    lshift = function(a, n) return (a * 2 ^ n) % 4294967296 end,
    rshift = function(a, n) return math.floor((a % 4294967296) / 2 ^ n) end,
    bnot = function(a) return 4294967295 - (a % 4294967296) end,
}
local unusedBit = { band = function(a, b) local r, p = 0, 1; while a > 0 and b > 0 do if a % 2 == 1 and b % 2 == 1 then r = r + p end; a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2 end; return r end }

-- Any other game function exists and answers junk; any other `C_` namespace has every function.
local function AutoFunction() return Stub(function() return JunkList(MODE == "baseline" and 0 or 14) end) end
local function Namespace(seed)
    local space = seed or {}
    for _, fn in pairs(space) do stubs[fn] = true end
    return setmetatable(space, { __index = function(self, key) local fn = AutoFunction(); rawset(self, key, fn); return fn end })
end
setmetatable(G, { __index = function(self, key)
    if realType(key) ~= "string" or key:find("^RaiderIO") or key == "arg" or key == "LibStub" then return nil end
    local value
    if key:find("^C_") then value = Namespace(namespaces[key])
    elseif key == "Enum" or key == "Constants" then
        value = setmetatable({}, { __index = function(self, name)
            local group = setmetatable({}, { __index = function(inner, member) local id = #member; rawset(inner, member, id); return id end })
            rawset(self, name, group)
            return group
        end })
    elseif key:find("^%u") and key:find("%l") then value = AutoFunction()
    else return nil end
    rawset(self, key, value)
    return value
end })

-- The addon namespace.
local function Build(config)
    local ns = { coreutil = { issecretvalue = IsSecret, CombatLogGetCurrentEventInfo = G.C_CombatLog.GetCurrentEventInfo, GetDuelerInfo = G.GetDuelerInfo } }
    -- The real lookup, taken from coreutil.lua, which cannot load outside the game as a whole.
    do
        local source = io.open("modules/core/coreutil.lua", "rb"):read("*a"):gsub("\r\n?", "\n")
        local body = assert(source:match("\n(local function ResolveGlobal%(.-\nfunction coreutil%.GetGlobalIf%(.-\nend)\n"), "GetGlobal")
        G.geterrorhandler = function() return function(message) Note(escaped, "GetGlobal: " .. tostring(message), tostring(message)) end end
        G.strjoin = function(separator, ...) return table.concat({ ... }, separator) end
        assert(loadstring("local coreutil, addonName = ...\n" .. body))(ns.coreutil, "RaiderIO")
    end
    assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
    local utilSource = io.open("modules/core/util.lua", "rb"):read("*a"):gsub("\r\n?", "\n")
    local util = {}
    for _, name in ipairs({ "TableDeepCopy", "TableCount", "TableCopy" }) do
        local body = assert(utilSource:match("\n(function util:" .. name .. "%(.-\nend)\n"), name)
        assert(loadstring("local util = ...\n" .. body))(util)
    end
    local listeners = {}
    local callback = {}
    function callback:RegisterEvent(fn, ...) for _, event in ipairs({ ... }) do listeners[#listeners + 1] = { event, fn } end end
    callback.RegisterUnitEvent, callback.RegisterEventOnce = function(self, fn, event) self:RegisterEvent(fn, event) end, callback.RegisterEvent
    function callback:UnregisterEvent() end
    function callback:UnregisterCallback() end
    local queued = 0
    local beacon = { Protocol = 8 }
    function beacon:QueueMessage() queued = queued + 1; if MODE ~= "baseline" and Random(ODDS + 1) == 1 then return false, "rejected" end return true end
    function beacon:GetStatus() return Real({ enabled = true, supported = true, width = 1 }) end
    function beacon:IsEnabled() return Real(true) end
    function beacon:CanObserveJourneyCombat() return Real(true) end
    setmetatable(beacon, { __index = function(self, key) local fn = function() return JunkList(MODE == "baseline" and 0 or 4) end; rawset(self, key, fn); return fn end })
    local modules = { Util = util, Callback = callback, ClientBeacon = beacon }
    function ns:GetModule(name) return modules[name] end
    ns.ClientBeacon = beacon
    do
        -- The real beacon and its packet transport, on a small stand-in for the module system.
        local function Anything(seed) return setmetatable(seed or {}, { __index = function(self, key) local fn = function() end; rawset(self, key, fn); return fn end }) end
        util.GetRaidByInstanceMapID = function(_, map) return map == 409 and {} or nil end
        Anything(util)
        modules.Config = Anything({ IsEnabled = function() return true end })
        modules.CombatLog, modules.JSON = Anything(), Anything({ TableToJSON = function() return "{}" end })
        modules.ClientBeacon = nil
        function ns:NewModule(name)
            local module = { enabled = false }
            function module:IsEnabled() return self.enabled end
            function module:Enable() if not self.enabled then self.enabled = true; if self.OnEnable then self:OnEnable() end end end
            function module:Disable() if self.enabled then self.enabled = false; if self.OnDisable then self:OnDisable() end end end
            modules[name] = module
            return module
        end
        -- A Safety that lets everything through, so that an error reaches the dispatcher instead of stopping a module.
        ns.Safety = {
            Wrap = function(_, fn) return fn end, Run = function(_, fn, ...) return fn(...) end,
            Report = function(name, issue) Note(escaped, "Safety.Report " .. tostring(name) .. ": " .. tostring(issue):match("^[^\n]*"), issue) end,
            OnTrip = function() end, Stop = function() end, GuardLifecycle = function() end, GuardFrame = function() end,
            Timers = function() return G.C_Timer end, Hooks = function() return G.hooksecurefunc end,
            GuardCallback = function(_, guarded) return guarded end, CanRegisterEvent = function() return true end,
            IsTripped = function() return false end, GetDiagnostics = function() return {} end,
        }
        ns.coreutil.RegionalUniqueNamesEnabled = function() return false end
        ns.coreutil.IsPlayerAtEffectiveMaxLevel = function() return false end
        ns.coreutil.FrameRegisterEvent = function(frame, event) return frame:RegisterEvent(event) ~= false end
        ns.coreutil.FrameUnregisterEvent = function(frame, event) frame:UnregisterEvent(event) end
        ns.coreutil.FrameRegisterUnitEvent = function(frame, event, ...) return frame:RegisterUnitEvent(event, ...) ~= false end
        function ns:GetClientConfig() return ns.CLIENT_CONFIG end
        ns.PrintWithAddonPrefix = function() end
        ns.CLIENT_CONFIG = config
        for _, file in ipairs({
            "libs/LibStub/LibStub.lua", "libs/LibClientBeacon-1.0/LibClientBeacon-1.0.lua", "libs/LibClientBeacon-1.0/PacketTransport.lua",
            "modules/beacon/beacon-diagnostic-graphics.lua", "modules/beacon/beacon-diagnostics.lua", "modules/beacon/beacon-debug.lua",
            "modules/beacon/beacon-summary.lua", "modules/misc/character-observations.lua", "modules/beacon/beacon.lua",
        }) do
            context = "load " .. file
            local ok, issue = xpcall(function() assert(loadfile(file))("RaiderIO", ns) end, debug.traceback)
            if not ok then Note(escaped, "LOAD " .. file .. ": " .. tostring(issue):match("^[^\n]*"), issue) end
        end
        local real = modules.ClientBeacon
        if real then
            Dispatch("beacon OnLoad", function() real:OnLoad() end)
            beacon = real
            ns.ClientBeacon = real
        end
    end
    ns.FrameServerTime = function() return 1794000000 + math.floor(clock) end
    return ns, listeners, function() return queued end
end

local SCOPE = "12345678-1234-1234-1234-123456789abc"
local function Config()
    return {
        enableJourneyMetadata = true, enableClientBeacon = true, enableJourneys = true, enableJourneyHeartbeats = true,
        enableJourneyObservations = true, enableJourneyDolls = true, beaconConfigMarker = 4660,
        journeyMetadataScope = { id = SCOPE }, journeySourceInstallId = "source-install",
        journeyObservationProtocol = 2, journeyProgressProtocol = 1, journeyEncounterProtocol = 2,
        journeyCloseCallProtocol = 2, journeyMemoryObservationProtocol = 1, journeyRestedProtocol = 1, journeyGatheringProtocol = 1,
        journeyKillCounterProtocol = 1, journeyHistoryOriginProtocol = 1, journeyObservationPartsProtocol = 1,
        roamingThreatProtocol = 1, canonicalInstanceProtocol = 1,
    }
end

-- A complete schema 2 memory policy: every criterion is required by the validator.
local function Policy()
    local function P(scope, extra)
        local section = { repetition = { scope = scope, cooldownSeconds = 60 }, capture = { preSeconds = 5, postSeconds = 5 } }
        for key, value in pairs(extra or {}) do section[key] = value end
        return section
    end
    local function Who(id) return { { identity = "id-" .. id, ids = { id }, aliases = {} } } end
    local closeCall = P("episode", { maximumRemainingHealthPercent = 20, aliveSettleSeconds = 3, hostileDamageMaximumAgeSeconds = 5, maximumObservationGapSeconds = 3 })
    closeCall.capture.confirmationTimeoutSeconds = 30
    return { schemaVersion = 2, policyVersion = "7", capability = "journey-memory-v2", criteria = {
        closeCall = closeCall,
        perseverance = P("period", { minimumFailedAttempts = 2, minimumAttemptSeconds = 1, inactivityExpiryDays = 7 }),
        clutchVictory = P("episode", { maximumLivingRaidMembers = 5, maximumLivingRaidPercent = 20, maximumLivingPartyMembers = 2 }),
        comeback = P("episode", { sustainedRecoverySeconds = 5 }),
        itemGift = P("identity", { minimumUsableCapacityIncrease = 1, minimumIncomingItemQuantity = 1, usefulness = "capacity-increase", eligibleItemIds = {} }),
        currencyGift = P("character", { minimumCopper = 100, minimumPreTradeBalancePercent = 10 }),
        roamingThreat = P("identity", { identities = Who(12345), minimumLevelLead = 1 }),
        bossReveal = P("identity", { identities = {} }),
        canonicalInstance = P("identity", { identities = Who(36) }),
        collectible = P("identity", { minimumQuality = 3, identities = {} }),
        hunterTame = P("identity", { identities = {} }),
        legendary = P("identity", { identities = {} }),
        questSetPiece = P("identity", { identities = {} }),
        transport = P("identity", { identities = {} }),
        dangerousRoute = P("identity", { identities = {} }),
        fatalFall = P("character", { firstPresentation = "memorial" }),
        battlegroundObjective = P("identity", { decisivePresentation = P("episode"), identities = {} }),
        nemesis = P("period", { consecutiveDeaths = 2, formationWindowSeconds = 600, activePeriodDays = 7 }),
    } }
end

local function EventArguments()
    if MODE == "baseline" then return 1, "x", true end
    return JunkList(Random(6) - 1)
end

local function Session(seed)
    rng, clock, frames, hooks, timers, events, where = seed * 7919 + 1, 1000, {}, {}, {}, {}, nil
    G.RaiderIO_Journeys, G.RaiderIO_JourneyExport, G.RaiderIO_JourneyEvidenceProbe = nil, nil, nil
    rawset(G, "LibStub", nil)
    local config = Config()
    local mode = MODE
    MODE = "baseline" -- the files load against a sane game; the fake game turns hostile afterwards
    local ns, listeners, Queued = Build(config)
    ns.CLIENT_CONFIG = config
    -- Encounter episodes go through the memory observation instead when it is offered, so cover both.
    if seed % 2 == 1 then ns.CLIENT_CONFIG.journeyMemoryObservationProtocol = nil end
    -- Every third session collects under an explicit source activation, which the journal echoes to the desktop.
    local activated = seed % 3 == 0 and not os.getenv("REPLAY_NO_ACTIVATION")
    if activated then
        local install, epoch, ticket = "11111111-1111-4111-8111-111111111111", "22222222-2222-4222-8222-222222222222", "33333333-3333-4333-8333-333333333333"
        config.journeyErasureProtocol, config.journeySourceInstallId, config.journeySourceOwnerEpoch, config.journeySourceActivationTicket = 2, install, epoch, ticket
        config.journeySourceActivation = { protocol = 2, kind = "activate", installId = install, sequence = 1, activationId = "1:" .. ("a"):rep(64),
            ownerEpoch = epoch, scopeId = SCOPE, ticketId = ticket }
    end
    ns.CLIENT_JOURNEY_CATALOG = {
        format = 3, revision = 5, levelCap = 60, game = "wowforever", clientVersions = { "1.60.1" },
        observationProtocol = 2, loadingScreenProtocol = 1, cinematicProtocol = 1, memoryPolicy = Policy(), sourceErasureProtocol = activated and 2 or nil,
        rules = {
            { key = "started", source = "journal_created", valueRange = { 0, 59 }, kind = "started", once = "rule" },
            { key = "journal-started", source = "journal_started", values = { 0 }, kind = "started", once = "rule" },
            { key = "death", source = "player_death", values = { 0 }, kind = "death", once = "always" },
        },
    }
    for _, file in ipairs(FILES) do
        context = "load " .. file
        local chunk = assert(loadfile(file))
        local ok, issue = xpcall(function() chunk("RaiderIO", ns) end, debug.traceback)
        if not ok then Note(escaped, "LOAD " .. file .. ": " .. tostring(issue):match("^[^\n]*"), issue) end
        if file:find("catalog") and ns.CLIENT_JOURNEY_CATALOG and realType(ns.CLIENT_JOURNEY_CATALOG.clientVersions) == "table" then
            version = ns.CLIENT_JOURNEY_CATALOG.clientVersions[1] or version
        end
    end
    local function Fire(event, ...)
        for _, frame in ipairs(frames) do
            if frame.registered[event] and frame.scripts.OnEvent then Dispatch("event " .. event, frame.scripts.OnEvent, frame, event, ...) end
        end
        for _, listener in ipairs(listeners) do
            if listener[1] == event then Dispatch("callback " .. event, listener[2], event, ...) end
        end
    end
    local function Idle()
        for _, frame in ipairs(frames) do
            if frame.scripts.OnUpdate then Dispatch("OnUpdate", frame.scripts.OnUpdate, frame, mode == "baseline" and 0.02 or (Random(3) == 1 and Junk() or 0.02)) end
        end
        local due = timers; timers = {}
        for _, fn in ipairs(due) do Dispatch("timer", fn) end
        clock = clock + 1
    end
    -- A sane login, so that the journal has a character before the game turns hostile.
    Fire("RAIDERIO_CONFIG_READY"); Fire("PLAYER_LOGIN"); Fire("PLAYER_ENTERING_WORLD", true, false)
    Fire("LOADING_SCREEN_DISABLED"); Idle(); Fire("TIME_PLAYED_MSG", 3600, 600); Idle()
    if os.getenv("REPLAY_STATUS") then
        local status = ns.JourneyJournal.GetStatus()
        for key, value in pairs(status) do print("status", key, tostring(value)) end
        print("journal.error", tostring(ns.JourneyJournal.error))
    end
    if os.getenv("REPLAY_STATUS") then
        local function Show(label, ...) local out = {}; for i = 1, select("#", ...) do out[i] = tostring((select(i, ...))) end; print("gate", label, table.concat(out, ", ")) end
        Show("encounter adapter", ns.JourneyEncounterAdapter.GetProtocol())
        Show("close call", ns.JourneyCloseCallEpisodes.GetProtocol())
        Show("roaming threat", ns.JourneyRoamingThreat.GetProtocol())
        Show("canonical instance", ns.JourneyJournal.CanonicalInstanceProtocol())
        Show("encounter ready", ns.JourneyJournal.EncounterEpisodeReady())
        Show("encounter protocol", ns.JourneyJournal.EncounterEpisodeProtocol())
        Show("roaming supported", ns.JourneyJournal.RoamingThreatSupported())
        Show("activation current", ns.JourneyErasure.Current(G.RaiderIO_Journeys, ns.CLIENT_CONFIG, ns.CLIENT_JOURNEY_CATALOG))
        Show("activation apply", ns.JourneyErasure.Apply(G.RaiderIO_Journeys, ns.CLIENT_CONFIG, ns.CLIENT_JOURNEY_CATALOG))
        Show("saved erasure", G.RaiderIO_Journeys and G.RaiderIO_Journeys.erasure, G.RaiderIO_Journeys and G.RaiderIO_Journeys.version)
        local status, issue = ns.JourneyMemoryPolicy.GetStatus()
        Show("memory policy", status, issue)
        if status then for key, value in pairs(status) do Show("  policy." .. key, value) end end
    end
    -- Coherent stretches of play. The event arguments are sane; what the fake game answers follows the mode.
    local function Pull(encounterId, success)
        inEncounter, health = true, 1000
        inCombat = true; Fire("PLAYER_REGEN_DISABLED"); Fire("ENCOUNTER_START", encounterId, "Boss", 1, 5); Idle()
        for step = 1, 6 do
            health = step == 3 and 80 or step == 4 and 150 or 900
            Fire("UNIT_HEALTH", "player"); Fire("UNIT_HEALTH", "party1"); Fire("UNIT_FLAGS", "party2")
            if step == 2 then Fire("GROUP_ROSTER_UPDATE") end
            if step == 5 then Fire("UNIT_CONNECTION", "party1", false) end
            Fire("COMBAT_LOG_EVENT_UNFILTERED"); Fire("UNIT_COMBAT", "player", "WOUND", "", 400, 1)
            Idle(); Idle()
        end
        if success == nil then dead = true; Fire("PLAYER_DEAD"); Idle(); dead = false; Fire("PLAYER_ALIVE"); Fire("PLAYER_UNGHOST") end
        inEncounter = false
        Fire("ENCOUNTER_END", encounterId, "Boss", 1, 5, success or 0); inCombat = false; Fire("PLAYER_REGEN_ENABLED"); Idle(); Idle()
    end
    local function Scenario()
        Pull(663, 0); Pull(663, 0); Pull(663, nil); Pull(663, 1)
        Fire("PLAYER_TARGET_CHANGED"); Idle()
        -- Out into the open world, a dangerous creature targeted there, and back in through a loading screen.
        local function Travel(place)
            Fire("PLAYER_LEAVING_WORLD"); Fire("LOADING_SCREEN_ENABLED"); where = place
            Fire("PLAYER_ENTERING_WORLD", false, false); Fire("LOADING_SCREEN_DISABLED"); Fire("ZONE_CHANGED_NEW_AREA"); Idle(); Idle()
        end
        -- The player's own commands: a transport test and the evidence probe.
        Dispatch("command test", function() ns.JourneyJournal.Test() end)
        Dispatch("command probe start", function() ns.JourneyEvidenceProbe.Command("start", "trade") end)
        if ns.JourneyJournal.ResendActivation then Dispatch("activation resend", ns.JourneyJournal.ResendActivation) end
        Travel("none"); Fire("PLAYER_TARGET_CHANGED"); Idle()
        Dispatch("command probe sample", function() ns.JourneyEvidenceProbe.Command("sample") end)
        Travel("party")
        Travel("raid"); Pull(610, 1); Travel("party")
        Dispatch("command probe stop", function() ns.JourneyEvidenceProbe.Command("stop") end)
        inCombat = true; Fire("PLAYER_REGEN_DISABLED"); health = 50; Fire("UNIT_HEALTH", "player"); Idle(); Idle(); health = 1000; Fire("UNIT_HEALTH", "player")
        for _ = 1, 6 do Idle() end
        inCombat = false; Fire("PLAYER_REGEN_ENABLED"); for _ = 1, 6 do Idle() end
        Fire("PLAYER_LEVEL_UP", 31); Fire("PLAYER_XP_UPDATE", "player"); Fire("SKILL_LINES_CHANGED"); Fire("UPDATE_FACTION")
        Fire("CHAT_MSG_LOOT", "You receive loot: |cff0070dd|Hitem:12345::::::::30:::::|h[Thing]|h|r.", "", "", "", "Traveler")
        Fire("ZONE_CHANGED_NEW_AREA"); Fire("PLAYER_LEAVING_WORLD"); Fire("LOADING_SCREEN_ENABLED")
        Fire("PLAYER_ENTERING_WORLD", false, false); Fire("LOADING_SCREEN_DISABLED"); Idle()
        for _ = 1, 40 do Idle() end
    end
    MODE = mode
    Scenario()
    for _ = 1, ROUNDS do
        if Random(2) == 1 then Scenario() end
        local names = {}
        for event in pairs(events) do names[#names + 1] = event end
        for _, listener in ipairs(listeners) do names[#names + 1] = listener[1] end
        table.sort(names)
        for _, event in ipairs(names) do
            if event ~= "PLAYER_LOGOUT" then Fire(event, EventArguments()) end
            if Random(4) == 1 then Idle() end
        end
        for index = 1, #hooks do Dispatch("hook", hooks[index], EventArguments()) end
        Idle()
    end
    Fire("PLAYER_LOGOUT")
    return Queued(), #frames, #hooks
end

local hit = {}
if os.getenv("REPLAY_COVERAGE") then
    debug.sethook(function(_, line)
        local source = debug.getinfo(2, "S").source
        local lines = hit[source]
        if not lines then lines = {}; hit[source] = lines end
        lines[line] = true
    end, "l")
end

local queued, frameCount, hookCount = 0, 0, 0
-- The modes to run, each with its number of seeds.
local PLAN = TEST and { { "baseline", 3 }, { "secret", 10 }, { "fuzz", 6 } } or { { MODE, MODE == "baseline" and 3 or SEEDS } }
local sessions = 0
for _, step in ipairs(PLAN) do
    MODE = step[1]
    for seed = 1, step[2] do
        local q, f, h = Session(seed)
        queued, frameCount, hookCount = queued + q, f, h
        sessions = sessions + 1
    end
end
debug.sethook()

if TEST and not next(caught) and not next(escaped) then
    print(("Journeys and beacon replay: %d sessions (sane, secret and junk answers) ran without an error"):format(sessions))
    return
end
print(("mode %s: %d frames, %d hooks, %d messages queued"):format(TEST and "test" or MODE, frameCount, hookCount, queued))
local function Report(title, bucket)
    local keys = {}
    for key in pairs(bucket) do keys[#keys + 1] = key end
    table.sort(keys)
    print(("== %s: %d distinct"):format(title, #keys))
    for _, key in ipairs(keys) do
        local entry = bucket[key]
        print(("%6dx %s\n        %s   [first during: %s]"):format(entry.count, key, entry.message:gsub("\n", "\n        "):sub(1, os.getenv("REPLAY_TRACE") and 900 or 160), entry.context))
    end
end
Report("caught by a pcall in our code", caught)
Report("escaped to the dispatcher", escaped)
if next(hit) then
    print("== lines run")
    local names = {}
    for source in pairs(hit) do if source:find("modules/") or source:find("libs/LibClientBeacon") then names[#names + 1] = source end end
    table.sort(names)
    for _, source in ipairs(names) do
        local total, run = 0, 0
        for text in io.lines(source:sub(2)) do
            total = total + 1
            if not hit[source][total] and (text:match("^%s*$") or text:match("^%s*%-%-") or text:match("^%s*end[%s,)]*$") or text:match("^%s*else%s*$") or text:match("^%s*[%]})]+,?%s*$")) then hit[source][total] = "skip" end
        end
        local code = 0
        for line = 1, total do if hit[source][line] == true then run = run + 1; code = code + 1 elseif not hit[source][line] then code = code + 1 end end
        print(("%5.1f%%  %5d / %5d  %s"):format(run / code * 100, run, code, source:gsub("^.*/", "")))
    end
end
-- REPLAY_LINES=<file name part>:<from>-<to> lists which of those lines ran.
local want = os.getenv("REPLAY_LINES")
if want then
    local name, from, to = want:match("^(.-):(%d+)%-(%d+)$")
    for source, lines in pairs(hit) do
        if source:find(name, 1, true) then
            local number = 0
            for text in io.lines(source:sub(2)) do
                number = number + 1
                if number >= tonumber(from) and number <= tonumber(to) then
                    print((lines[number] == true and "RUN " or lines[number] == "skip" and "    " or " -  ") .. number .. ": " .. text:sub(1, 150))
                end
            end
        end
    end
end
-- REPLAY_SITES=1 lists every line holding a pcall in the journeys and beacon files and whether it ran.
if os.getenv("REPLAY_SITES") then
    print("== pcall lines")
    local names = {}
    for source in pairs(hit) do if source:find("modules/") or source:find("libs/LibClientBeacon") then names[#names + 1] = source end end
    table.sort(names)
    for _, source in ipairs(names) do
        local number = 0
        for text in io.lines(source:sub(2)) do
            number = number + 1
            if text:find("pcall(", 1, true) and not text:match("^%s*%-%-") then
                print((hit[source][number] == true and "RUN  " or "  -  ") .. source:gsub("^.*/", "") .. ":" .. number .. "  " .. text:gsub("^%s+", ""):sub(1, 100))
            end
        end
    end
end
if TEST then
    os.exit(1)
end
