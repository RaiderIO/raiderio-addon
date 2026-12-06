-- dependencies: safety, coreutil, data, module, callback, config, util

local ns = select(2, ...) ---@class ns @The addon namespace.

---@class ActivityTelemetryModule : Module
local activity = ns:NewModule("ActivityTelemetry") ---@type ActivityTelemetryModule
local unguardedCallback = ns:GetModule("Callback") ---@type CallbackModule
local callback = ns.Safety.GuardCallback("activity", unguardedCallback)
local config = ns:GetModule("Config") ---@type ConfigModule
local util = ns:GetModule("Util") ---@type UtilModule

local C_Timer = ns.Safety.Timers("activity")
local GameRulesUtil = ns.coreutil.GetGlobal("table", "GameRulesUtil") ---@type { GetEffectiveMaxLevelForPlayer: fun(): number }

local CONTEXT_VERSION = 1
local MAX_CONTEXT_ENTRIES = 2048
local CONTEXT_RETENTION_SECONDS = 7 * 24 * 60 * 60
local XP_SAMPLE_SECONDS = 60
local LAST_EQUIPMENT_SLOT = 19

---@alias ActivityCharacterEvent "login"|"logout"|"level"|"sample"

---@class ActivityCharacterProgression
---@field public xp? number
---@field public xpMax? number
---@field public uiMapId? number
---@field public levelCap number
---@field public reachedMax boolean

---@class ActivityCharacterEquipment
---@field public slot number
---@field public itemId number

---@class ActivityCharacterEntry
---@field public guid string
---@field public classId number
---@field public level number
---@field public observedAt number @Seconds. The desktop consumer owns validity intervals.
---@field public event ActivityCharacterEvent
---@field public progression? ActivityCharacterProgression
---@field public equipment? ActivityCharacterEquipment[]

---@class ActivityCharacterContext
---@field public version number
---@field public entries ActivityCharacterEntry[]

local clientConfig = ns:GetClientConfig()
local buildVersion = GetBuildInfo()
local stopped = false -- set once the safety boundary stops this module
local xpTicker ---@type FunctionContainer?
local xpChanged = false
local lastXP, lastXPMax, lastLevel ---@type number?, number?, number?
local lastEntry ---@type ActivityCharacterEntry?

---@generic T
---@param list? T[]
---@param value T
---@return boolean
local function ListContains(list, value)
    return list ~= nil and util:TableContains(list, value) ~= nil
end

---@return boolean
local function IsTrackingEnabled()
    if not config:Get("allowClientToControlCombatLog")
        or not clientConfig
        or not ListContains(clientConfig.activityTelemetryBuilds, buildVersion) then
        return false
    end
    local outdoorMapIds = clientConfig.activityTelemetryOutdoorMapIds
    local delveMapIds = clientConfig.activityTelemetryDelveMapIds
    return (clientConfig.enableWorldActivityTracking == true and outdoorMapIds ~= nil and outdoorMapIds[1] ~= nil)
        or (clientConfig.enableDelveActivityTracking == true and delveMapIds ~= nil and delveMapIds[1] ~= nil)
end

---@param instanceMapID number
---@return boolean
local function IsActivityMap(instanceMapID)
    if not IsTrackingEnabled() then
        return false
    end
    return (clientConfig.enableWorldActivityTracking == true and ListContains(clientConfig.activityTelemetryOutdoorMapIds, instanceMapID))
        or (clientConfig.enableDelveActivityTracking == true and ListContains(clientConfig.activityTelemetryDelveMapIds, instanceMapID))
end

---@param level number
---@return number? xp, number? xpMax
local function ReadXP(level)
    -- PLAYER_LEVEL_UP can precede the UnitLevel and XP updates. Never pair old XP with the new level.
    if UnitLevel("player") ~= level then
        return
    end
    local xp, xpMax = UnitXP("player"), UnitXPMax("player")
    if xp >= 0 and xpMax >= xp then
        return xp, xpMax
    end
end

--- Removes the oldest samples first, and the oldest entries once no samples are left.
---@param entries ActivityCharacterEntry[]
---@param limit number
local function TrimEntries(entries, limit)
    while #entries > limit do
        local removeIndex = 1
        for i, entry in ipairs(entries) do
            if entry.event == "sample" then
                removeIndex = i
                break
            end
        end
        table.remove(entries, removeIndex)
    end
end

--- Drops entries past the retention window. Returns nothing if the saved history has another version.
---@param now number
---@return ActivityCharacterEntry[]? entries
local function PruneContext(now)
    local history = _G.RaiderIO_ActivityCharacterContext ---@type ActivityCharacterContext?
    if type(history) ~= "table" or history.version ~= CONTEXT_VERSION then
        return
    end
    local entries = {} ---@type ActivityCharacterEntry[]
    if type(history.entries) == "table" then
        for _, entry in ipairs(history.entries) do
            if type(entry) == "table" and type(entry.observedAt) == "number" and entry.observedAt >= now - CONTEXT_RETENTION_SECONDS then
                entries[#entries + 1] = entry
            end
        end
    end
    TrimEntries(entries, MAX_CONTEXT_ENTRIES)
    history.entries = entries
    return entries
end

---@param event string @A game event, `RAIDERIO_PLAYER_LOGIN` or `sample`.
---@return ActivityCharacterEvent
local function GetEntryEvent(event)
    if event == "PLAYER_LOGOUT" then
        return "logout"
    elseif event == "PLAYER_LEVEL_UP" then
        return "level"
    elseif event == "sample" then
        return "sample"
    end
    return "login"
end

---@return ActivityCharacterEquipment[]
local function GetEquipment()
    local equipment = {} ---@type ActivityCharacterEquipment[]
    for slot = 1, LAST_EQUIPMENT_SLOT do
        local itemID = GetInventoryItemID("player", slot)
        if itemID and itemID > 0 then
            equipment[#equipment + 1] = { slot = slot, itemId = itemID }
        end
    end
    return equipment
end

--- `PLAYER_LEVEL_UP` can arrive before the new XP values, so they are read again on the next frame.
---@param entry ActivityCharacterEntry
local function UpdateLevelUpXP(entry)
    C_Timer.After(0, function()
        if not IsTrackingEnabled() or not entry.progression then
            return
        end
        local xp, xpMax = ReadXP(entry.level)
        if not xp then
            return
        end
        entry.progression.xp, entry.progression.xpMax = xp, xpMax
        if lastEntry == entry then
            lastXP, lastXPMax = xp, xpMax
        end
    end)
end

---@param event string @A game event, `RAIDERIO_PLAYER_LOGIN` or `sample`.
---@param newLevel? number @The level from `PLAYER_LEVEL_UP`.
local function SaveContext(event, newLevel)
    local observedAt = GetServerTime()
    local entries = PruneContext(observedAt)
    local history = _G.RaiderIO_ActivityCharacterContext ---@type ActivityCharacterContext?
    -- A newer addon version wrote the history. Leave it as it is.
    if not IsTrackingEnabled() or (type(history) == "table" and type(history.version) == "number" and history.version > CONTEXT_VERSION) then
        return
    end
    local guid = UnitGUID("player")
    local _, _, classID = UnitClass("player")
    local level = UnitLevel("player") ---@type number?
    if event == "PLAYER_LEVEL_UP" then
        level = tonumber(newLevel)
    end
    if not guid or not classID or classID <= 0 or not level or level <= 0 then
        return
    end
    local entryEvent = GetEntryEvent(event)
    local levelCap = GameRulesUtil.GetEffectiveMaxLevelForPlayer()
    local recordProgression = level < levelCap or entryEvent == "level"
    local xp, xpMax ---@type number?, number?
    if recordProgression then
        xp, xpMax = ReadXP(level)
    end
    -- A sample only matters while leveling and when something changed since the last entry.
    if entryEvent == "sample" and (level >= levelCap or not xp or (xp == lastXP and xpMax == lastXPMax and level == lastLevel)) then
        return
    end
    ---@type ActivityCharacterEntry
    local entry = {
        guid = guid,
        classId = classID,
        level = level,
        observedAt = observedAt,
        event = entryEvent,
    }
    -- At the level cap only the login and logout metadata is kept, the progression timeline stops.
    if recordProgression then
        entry.progression = {
            xp = xp,
            xpMax = xpMax,
            uiMapId = C_Map.GetBestMapForUnit("player"),
            levelCap = levelCap,
            reachedMax = entryEvent == "level" and level >= levelCap,
        }
    end
    if entryEvent == "login" or entryEvent == "logout" then
        entry.equipment = GetEquipment()
    end
    entries = entries or {}
    TrimEntries(entries, MAX_CONTEXT_ENTRIES - 1)
    entries[#entries + 1] = entry
    _G.RaiderIO_ActivityCharacterContext = { version = CONTEXT_VERSION, entries = entries } ---@type ActivityCharacterContext
    lastXP, lastXPMax, lastLevel = xp, xpMax, level
    lastEntry = entry
    xpChanged = false
    if entryEvent == "level" and not xp then
        UpdateLevelUpXP(entry)
    end
end

local function StopXPSampling()
    if xpTicker then
        xpTicker:Cancel()
        xpTicker = nil
    end
    xpChanged = false
end

local function OnXPSampleTick()
    if xpChanged then
        xpChanged = false
        SaveContext("sample")
    end
end

---@param level? number @Defaults to the current player level.
local function RefreshXPSampling(level)
    level = tonumber(level) or UnitLevel("player")
    if not IsTrackingEnabled() or not level or level <= 0 or level >= GameRulesUtil.GetEffectiveMaxLevelForPlayer() then
        StopXPSampling()
    elseif not xpTicker then
        xpTicker = C_Timer.NewTicker(XP_SAMPLE_SECONDS, OnXPSampleTick)
    end
end

---@param event string
---@param newLevel? number
local function OnCharacterEvent(event, newLevel)
    SaveContext(event, newLevel)
    if event == "PLAYER_LOGOUT" then
        StopXPSampling()
    else
        RefreshXPSampling(event == "PLAYER_LEVEL_UP" and newLevel or nil)
    end
end

---@param unit string
local function OnXPChanged(_, unit)
    if xpTicker and unit == "player" then
        xpChanged = true
    end
end

local function OnSettingsSaved()
    if stopped then
        return
    end
    PruneContext(GetServerTime())
    RefreshXPSampling()
end

--- Once stopped, this must not keep combat logging on for activity maps.
---@return boolean
function activity:IsTrackingEnabled()
    return not stopped and IsTrackingEnabled()
end

---@param instanceMapID number
---@return boolean
function activity:IsActivityMap(instanceMapID)
    return not stopped and IsActivityMap(instanceMapID)
end

---@return boolean
function activity:CanLoad()
    return config:IsEnabled()
end

function activity:OnLoad()
    ns.Safety.OnTrip("activity", function()
        stopped = true
        StopXPSampling()
    end)
    callback:RegisterEvent(OnSettingsSaved, "RAIDERIO_SETTINGS_SAVED")
    callback:RegisterEvent(OnCharacterEvent, "PLAYER_LEVEL_UP")
    callback:RegisterEvent(OnXPChanged, "PLAYER_XP_UPDATE")
    -- The logout save still has to run after this module stops.
    unguardedCallback:RegisterEvent(OnCharacterEvent, "PLAYER_LOGOUT")
    OnSettingsSaved()
    OnCharacterEvent("RAIDERIO_PLAYER_LOGIN")
end
