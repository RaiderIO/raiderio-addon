-- dependencies: module, config, util, render

local ns = select(2, ...) ---@class ns @The addon namespace.
local ScrollBoxUtil = ns.coreutil.ScrollBoxUtil
local HookUtil = ns.coreutil.HookUtil

---@class WhoTooltipModule : Module
local tooltip = ns:NewModule("WhoTooltip") ---@type WhoTooltipModule
local config = ns:GetModule("Config") ---@type ConfigModule
local util = ns:GetModule("Util") ---@type UtilModule
local render = ns:GetModule("Render") ---@type RenderModule

---@class WhoFrameButtonPolyfill : Button
---@field public index? number @Used on Retail
---@field public whoIndex? number @Used on Classic
---@field public tooltip1? string @Used on Forever
---@field public tooltip2? string @Used on Forever
---@field public tooltip3? string @Used on Forever

---@param self WhoFrameButtonPolyfill
---@return number? whoIndex
local function GetIndex(self)
    return self.index or self.whoIndex
end

---@param self WhoFrameButtonPolyfill
local function OnEnter(self)
    local index = GetIndex(self)
    if not index or not config:Get("enableWhoTooltips") then
        return
    end
    local info = C_FriendList.GetWhoInfo(index)
    if not info or not info.fullName or not util:IsMaxLevel(info.level) then
        return
    end
    -- Forever's group finder rows span the window, so a tooltip beside the row covers its neighbors: it goes under the side tabs.
    local sideTab = LFGWhoListFrame and LFGParentFrame and LFGParentFrame.WhoListingTab
    -- the row shows its cut-off columns in the tooltip, which moving the tooltip clears
    local rowLines = sideTab and GameTooltip:IsOwned(self) and self.tooltip1 and self.tooltip2 and self.tooltip3
    local ownerSet, ownerExisted, ownerSetSame = util:SetOwnerSafely(GameTooltip, self, sideTab and "ANCHOR_NONE" or "ANCHOR_LEFT")
    if sideTab then
        GameTooltip:ClearAllPoints()
        GameTooltip:SetPoint("TOPLEFT", sideTab, "BOTTOMLEFT", 0, -2)
    end
    if rowLines then
        GameTooltip:SetText(self.tooltip1, NORMAL_FONT_COLOR:GetRGB())
        GameTooltip:AddLine(self.tooltip2, 1, 1, 1)
        GameTooltip:AddLine(self.tooltip3, 1, 1, 1)
        GameTooltip:Show()
    end
    if render:ShowProfile(GameTooltip, info.fullName, render.Preset.UnitSmartPadding(ownerExisted)) then
        return
    end
    if ownerSet and not ownerExisted and ownerSetSame then
        GameTooltip:Hide()
    end
end

---@param self WhoFrameButtonPolyfill
local function OnLeave(self)
    local index = GetIndex(self)
    if not index or not config:Get("enableWhoTooltips") then
        return
    end
    GameTooltip:Hide()
end

---@param frame Frame
local function OnScroll(frame)
    if not config:Get("enableWhoTooltips") then
        return
    end
    if not frame:IsMouseOver() then
        return
    end
    GameTooltip:Hide()
    util:ExecuteFocusWidgetOnEnterSafely()
end

-- Forever uses `LFGWhoListFrame` and the other flavors use `WhoFrame`.
local function GetWhoFrame()
    return WhoFrame or LFGWhoListFrame
end

function tooltip:CanLoad()
    return (GetWhoFrame() or WhoListScrollFrame) and config:IsEnabled()
end

function tooltip:OnLoad()
    self:Enable()
    local hookMap = { OnEnter = OnEnter, OnLeave = OnLeave }
    local whoFrame = GetWhoFrame()
    if whoFrame and whoFrame.ScrollBox then
        ScrollBoxUtil:OnViewFramesChanged(whoFrame.ScrollBox, function(buttons) HookUtil:MapOn(buttons, hookMap) end)
        ScrollBoxUtil:OnViewScrollChanged(whoFrame.ScrollBox, OnScroll)
        return
    end
    HookUtil:ClassicScrollFrame(WhoListScrollFrame, "WhoFrameButton%d", hookMap, OnScroll)
end
