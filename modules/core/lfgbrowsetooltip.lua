-- dependencies: module, config, util, render
-- flavor: forever

local ns = select(2, ...) ---@class ns @The addon namespace.
local canaccesstablekey = ns.coreutil.canaccesstablekey

-- Forever's group finder lists groups on its Browse tab, whose rows show their own tooltip frame instead of `GameTooltip`.
---@class LfgBrowseTooltipModule : Module
local tooltip = ns:NewModule("LfgBrowseTooltip") ---@type LfgBrowseTooltipModule
local config = ns:GetModule("Config") ---@type ConfigModule
local util = ns:GetModule("Util") ---@type UtilModule
local render = ns:GetModule("Render") ---@type RenderModule

---@param entryTooltip Frame @The group finder's own tooltip for the hovered row.
---@param resultID number
local function OnEntryTooltipShown(entryTooltip, resultID)
    if not config:Get("enableLFGTooltips") then
        return
    end
    local leaderInfo = C_LFGList.GetSearchResultLeaderInfo(resultID)
    -- the leader is secret while chat is locked down, as in an encounter
    if not leaderInfo or not canaccesstablekey(leaderInfo, "name", "level") or type(leaderInfo.name) ~= "string" or not util:IsMaxLevel(leaderInfo.level) then
        if GameTooltip:GetOwner() == entryTooltip then
            GameTooltip:Hide()
        end
        return
    end
    -- the leader's profile goes under the group's tooltip, which sits beside the row
    GameTooltip:SetOwner(entryTooltip, "ANCHOR_NONE")
    GameTooltip:SetPoint("TOPLEFT", entryTooltip, "BOTTOMLEFT", 0, -2)
    if not render:ShowProfile(GameTooltip, leaderInfo.name, render.Preset.UnitNoPadding()) then
        GameTooltip:Hide()
    end
end

---@param entryTooltip Frame
local function OnEntryTooltipHidden(entryTooltip)
    if GameTooltip:GetOwner() == entryTooltip then
        GameTooltip:Hide()
    end
end

function tooltip:CanLoad()
    return LFGBrowseSearchEntryTooltip and LFGBrowseSearchEntryTooltip_UpdateAndShow and config:IsEnabled()
end

function tooltip:OnLoad()
    self:Enable()
    hooksecurefunc("LFGBrowseSearchEntryTooltip_UpdateAndShow", OnEntryTooltipShown)
    LFGBrowseSearchEntryTooltip:HookScript("OnHide", OnEntryTooltipHidden)
end
