-- dependencies: module, callback, config, util
-- requires: debug mode

local ns = select(2, ...) ---@class ns @The addon namespace.
local issecretvalue = ns.coreutil.issecretvalue

---@class ServerLogModule : Module
local serverlog = ns:NewModule("ServerLog") ---@type ServerLogModule
local callback = ns:GetModule("Callback") ---@type CallbackModule
local config = ns:GetModule("Config") ---@type ConfigModule
local util = ns:GetModule("Util") ---@type UtilModule

local TRACKING_EVENTS = {
    "UNIT_AURA",
    "UNIT_FLAGS",
    "UNIT_MODEL_CHANGED",
    "UNIT_NAME_UPDATE",
    "UNIT_PHASE",
    "UNIT_SPELLCAST_CHANNEL_START",
    "UNIT_SPELLCAST_CHANNEL_STOP",
    "UNIT_SPELLCAST_START",
    "UNIT_SPELLCAST_STOP",
    "UNIT_TARGET",
}

local CHECKED = {}

---@return nil @The provided guid is checked if it's a player, and if the serverId is unknown, if that's the case we will log it into the SV and map it to our known regionId.
---@param guid? string
local function InspectPlayerGUID(guid)
    if issecretvalue(guid) or not guid then
        return
    end
    local guidType, serverId = strsplit("-", guid) ---@type string, string|number
    if guidType ~= "Player" then
        return
    end
    if CHECKED[serverId] then
        return
    end
    CHECKED[serverId] = true
    serverId = tonumber(serverId) or 0
    if serverId < 1 then
        return
    end
    local ltd, regionId = util:GetRegionForServerId(serverId)
    if ltd or regionId then
        return
    end
    local cache = _G.RaiderIO_MissingServers[serverId]
    if cache ~= nil then
        return
    end
    _G.RaiderIO_MissingServers[serverId] = ns.PLAYER_REGION_ID
end

---@param event WowEvent
---@param unit? string
local function OnEvent(event, unit)
    if issecretvalue(unit) or not unit or not UnitIsPlayer(unit) then
        return
    end
    local isPlayer = UnitIsUnit(unit, "player")
    if issecretvalue(isPlayer) or isPlayer then
        return
    end
    InspectPlayerGUID(UnitGUID(unit))
end

function serverlog:CanLoad()
    return config:IsEnabled() and config:Get("debugMode") -- TODO: do not load this module by default (it's not yet tested well enough) but we do load it if debug mode is enabled
end

function serverlog:OnLoad()
    self:Enable()
    InspectPlayerGUID(UnitGUID("player")) -- in case we are on a missing server we will ensure we log it with this call
end

function serverlog:OnEnable()
    callback:RegisterEvent(OnEvent, unpack(TRACKING_EVENTS))
end

function serverlog:OnDisable()
    callback:UnregisterEvent(OnEvent, unpack(TRACKING_EVENTS))
end
