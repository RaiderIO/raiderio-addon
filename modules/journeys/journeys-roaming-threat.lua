-- dependencies: safety, coreutil, validate, module

local ns = select(2, ...) ---@class ns @The addon namespace.

---@class JourneyRoamingThreatIdentity @One curated creature.
---@field public ids number[] @NPC IDs.
---@field public aliases number[] @Other NPC IDs of the same creature.

---@class JourneyRoamingThreatCriteria @The `roamingThreat` criteria of the memory policy.
---@field public identities JourneyRoamingThreatIdentity[]
---@field public minimumLevelLead number @How many levels above the player the creature must be.

---@class JourneyRoamingThreatContext @What the journal binds a run of observations to. A new table means a new run.
---@field public scopeId string
---@field public guid string
---@field public sessionId string
---@field public policyVersion string
---@field public catalogRevision number
---@field public clientBuild number
---@field public marker? number @The beacon configuration marker.
---@field public transport ClientBeaconModule @The beacon that owns the transport. The journal refuses a context without one.
---@field public criteria JourneyRoamingThreatCriteria

---@class JourneyRoamingThreatObservation @One targeted creature, with both GUID reads and the clock around them.
---@field public sequence number
---@field public monotonicBeforeMs number
---@field public monotonicAfterMs number
---@field public creatureGuidBefore string
---@field public creatureGuidAfter string
---@field public npcId number
---@field public unitLevel number @`-1` for a skull.
---@field public playerLevel number
---@field public unitExists true
---@field public unitIsPlayer false
---@field public unitIsDeadOrGhost false
---@field public signal "target"
---@field public unitToken "target"

---@class JourneyRoamingThreatPacket @What the journal receives for one observation.
---@field public protocol number
---@field public capability string
---@field public producerRevision string
---@field public observationId string
---@field public observation JourneyRoamingThreatObservation
---@field public scopeId string @These six are the context's.
---@field public guid string
---@field public sessionId string
---@field public policyVersion string
---@field public catalogRevision number
---@field public clientBuild number

-- Targeted curated creatures far enough above the player. Backend history owns firsts; no polling or per-NPC lifetime latch.
---@class JourneyRoamingThreat
local owner = {}
ns.JourneyRoamingThreat = owner
local PROTOCOL, MAX_ID, MAX_INTEGER, MAX_LEVEL, SKULL_LEVEL = 1, 0xffffffff, 9007199254740991, 255, -1
local PRODUCER, CAPABILITY = "native-roaming-threat-2", "journey-roaming-threat-v1"
local frame = CreateFrame("Frame")
if ns.Safety then ns.Safety.GuardFrame("journey-episodes", frame) end
-- `source` is nil until the first sample, which sets it before reading it.
local eventsReady, callbacksReady, source, counter, lastClock = false, false, nil, 0, nil ---@type boolean, boolean, JourneyRoamingThreatContext, number, number?
local EVENTS = { "PLAYER_TARGET_CHANGED" } ---@type WowEvent[]

local Known = ns.validate.IsKnown
local GetInteger = ns.validate.GetInteger

--- Calls a game API that may be missing or may fail.
---@generic T
---@param fn? fun(...: any): T?
---@param ... any
---@return T? value @Nil when the API is missing, failed, or answered a secret value.
local function Read(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, ...)
    if ok and Known(value) then return value end
end

---@guard value is number
---@param value any
---@param minimum number
---@param maximum number
---@return boolean @`true` for a readable whole number in the range.
local function Integer(value, minimum, maximum)
    return GetInteger(value, minimum, maximum) ~= nil
end

---@return number? seconds @`GetTimePreciseSec`, when it is readable and small enough to send as milliseconds.
local function Clock()
    local value = Read(GetTimePreciseSec)
    if type(value) == "number" and value >= 0 and value <= MAX_INTEGER / 1000 then return value end
end

---@param value? string @A unit GUID.
---@return number? npcId @Only for a creature GUID with every part in range.
local function Creature(value)
    if type(value) ~= "string" or #value > 128 then return nil end
    local realm, server, instance, npc, spawn = value:match("^Creature%-0%-(%d+)%-(%d+)%-(%d+)%-(%d+)%-(%x+)$")
    if not spawn then return nil end
    for _, part in ipairs({ realm, server, instance, npc }) do
        if not Integer(tonumber(part), 0, MAX_ID) then return nil end
    end
    npc = tonumber(npc) --[[@as number]] -- The pattern only lets digits through.
    return npc > 0 and npc or nil
end

---@return number? protocol @`PROTOCOL` when this client and the journal can observe roaming threats now.
function owner.GetProtocol()
    local journal = ns.JourneyJournal
    if not eventsReady or not callbacksReady or not journal.RoamingThreatSupported() then return nil end
    for _, event in ipairs(EVENTS) do
        if Read(frame.IsEventRegistered, frame, event) ~= true then return nil end
    end
    return PROTOCOL
end

---@param criteria JourneyRoamingThreatCriteria
---@param npc number
---@return boolean selected @Whether the policy lists this creature.
local function Selected(criteria, npc)
    for _, identity in ipairs(criteria.identities) do
        for _, id in ipairs(identity.ids) do if id == npc then return true end end
        for _, id in ipairs(identity.aliases) do if id == npc then return true end end
    end
    return false
end

---@return boolean
local function InOpenWorld()
    local _, instanceType = GetInstanceInfo()
    return Known(instanceType) and instanceType == "none"
end
-- A skull has no readable number, but the client only shows one far above the player.
---@param criteria JourneyRoamingThreatCriteria
---@param unitLevel? number
---@param playerLevel? number
---@return boolean
local function LeadMet(criteria, unitLevel, playerLevel)
    if not Integer(criteria.minimumLevelLead, 1, MAX_LEVEL) or not Integer(playerLevel, 1, MAX_LEVEL) then return false end
    if unitLevel == SKULL_LEVEL then return true end
    return Integer(unitLevel, 1, MAX_LEVEL) and unitLevel - playerLevel >= criteria.minimumLevelLead
end

--- Reads the target once and hands the journal an observation when it is a selected creature far enough above the player.
local function Sample()
    if owner.GetProtocol() ~= PROTOCOL then return end
    local journal = ns.JourneyJournal
    local actual = journal.RoamingThreatContext(source)
    if not actual then return end
    if actual ~= source then source, counter, lastClock = actual, 0, nil end
    if counter >= MAX_ID then return end
    -- All native unit predicates and both GUID reads occur in this callback's monotonic bracket.
    local before = Clock()
    if not before or lastClock and before < lastClock then return end
    local unit = "target"
    local first = Read(UnitGUID, unit)
    local npc = Creature(first)
    if not npc or not Selected(source.criteria, npc) then return end
    if Read(UnitExists, unit) ~= true or Read(UnitIsPlayer, unit) ~= false or Read(UnitIsDeadOrGhost, unit) ~= false then return end
    if not InOpenWorld() then return end
    local unitLevel, playerLevel = Read(UnitLevel, unit), Read(UnitLevel, "player")
    if not LeadMet(source.criteria, unitLevel, playerLevel) then return end
    local final = Read(UnitGUID, unit)
    local after = Clock()
    if final ~= first or not after or after < before or not journal.RoamingThreatMatches(source) then return end
    lastClock = after
    counter = counter + 1
    local observation = { sequence = counter, monotonicBeforeMs = floor(before * 1000), monotonicAfterMs = ceil(after * 1000),
        creatureGuidBefore = first, creatureGuidAfter = final, npcId = npc, unitLevel = unitLevel, playerLevel = playerLevel,
        unitExists = true, unitIsPlayer = false, unitIsDeadOrGhost = false, signal = "target", unitToken = unit }
    local packet = { protocol = PROTOCOL, capability = CAPABILITY, producerRevision = PRODUCER,
        observationId = source.sessionId .. ":roaming:" .. counter, observation = observation }
    for _, key in ipairs({ "scopeId", "guid", "sessionId", "policyVersion", "catalogRevision", "clientBuild" }) do packet[key] = source[key] end
    journal.EmitRoamingThreat(source, packet)
end
frame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_TARGET_CHANGED" then Sample() end
end)
eventsReady = true
for _, event in ipairs(EVENTS) do
    if not ns.coreutil.FrameRegisterEvent(frame, event) then eventsReady = false end
end
local callback = Read(ns.GetModule, ns, "Callback", true)
if callback and ns.Safety then callback = ns.Safety.GuardCallback("journey-episodes", callback) end
if callback then
    callback:RegisterEvent(function()
        if ns.JourneyJournal then ns.JourneyJournal.InvalidateRoamingThreat() end
    end, "RAIDERIO_CONFIG_READY", "RAIDERIO_SETTINGS_SAVED")
    callbacksReady = true
end
