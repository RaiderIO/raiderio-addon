---@meta

-- These are globals not covered by ketho annotation extension.
-- They either exist in a specific client flavor, or conditionally like a LOD addon.
-- If the global is not verified to exist it's typed as nillable.

--
-- MARK: Project constants
--

---@type number? @Forever only.
WOW_PROJECT_CAMELOT = nil

---@type number? @Classic only.
WOW_PROJECT_MISTS_CLASSIC = nil

--
-- MARK: Groups
--

---@type number
LE_PARTY_CATEGORY_INSTANCE = 2

---@type fun()? @Classic only. Elsewhere it is `C_PartyInfo.LeaveParty`.
LeaveParty = nil

--
-- MARK: Duels
--

---@type string?
DUEL_COUNTDOWN = nil

---@type string?
DUEL_WINNER_KNOCKOUT = nil

---@type string?
DUEL_WINNER_RETREAT = nil

---@type string?
ERR_DUEL_REQUESTED = nil

---@type string?
ERR_DUEL_CANCELLED = nil

---@type string?
SPELL_FAILED_NO_DUELING = nil

---@type string?
SPELL_FAILED_TARGET_DUELING = nil

---@type string?
SPELL_FAILED_CANT_DUEL_WHILE_STEALTHED = nil

---@type string?
SPELL_FAILED_CANT_DUEL_WHILE_INVISIBLE = nil

---@type string? @Not on classic.
HARDCORE_CAUSEOFDEATH_DUEL = nil

--
-- MARK: Loot and experience
--

---@type string?
LOOT_ITEM_SELF = nil

---@type string?
LOOT_ITEM_SELF_MULTIPLE = nil

---@type string?
LOOT_ITEM_PUSHED_SELF = nil

---@type string?
LOOT_ITEM_PUSHED_SELF_MULTIPLE = nil

---@type number? @Classic only.
LOOT_SLOT_ITEM = nil

---@type number? @Classic only.
LOOT_SLOT_MONEY = nil

---@type number? @Classic only.
LOOT_SLOT_CURRENCY = nil

---@type string?
COMBATLOG_XPGAIN_FIRSTPERSON = nil

--
-- MARK: Quests
--

---@type (fun(): number)? @Classic only.
GetNumRewardCurrencies = nil

---@type (fun(itemType: string, index: number): string, string|number, number, number)? @Classic only. The name, texture, amount and quality.
GetQuestCurrencyInfo = nil

---@type (fun(questID?: number): number)? @Classic only. Elsewhere it is `C_QuestLog.GetQuestRewardCurrencies`.
GetNumQuestLogRewardCurrencies = nil

---@type (fun(index: number, questID?: number): string, string|number, number, number, number)? @Classic only. The name, texture, amount, currency ID and quality. Elsewhere it is `C_QuestLog.GetQuestRewardCurrencyInfo`.
GetQuestLogRewardCurrencyInfo = nil

---@type (fun(): number, number)? @Classic only. Elsewhere it is `C_QuestLog.GetNumQuestLogEntries`.
GetNumQuestLogEntries = nil

---@type (fun(index: number): string?, number?, string|number|nil, boolean?, boolean?, boolean|number|nil, number?, number?)? @Classic only. Elsewhere it is `C_QuestLog.GetInfo`.
GetQuestLogTitle = nil

---@type (fun(): number)? @Classic only. It answers an index of the quest log. Elsewhere it is `C_QuestLog.GetSelectedQuest`.
GetQuestLogSelection = nil

---@class QuestInfoFrame : Frame
---@field public questLog? boolean|number @Set while the frame shows a quest of the quest log.

---@type QuestInfoFrame?
QuestInfoFrame = nil

---@type Frame?
QuestFrameRewardPanel = nil

---@type Frame?
QuestFrameProgressPanel = nil

--
-- MARK: Frames
--

---@type Frame?
MovieFrame = nil

---@type Frame & { GetColorAlpha?: (fun(self: Frame): number), GetColorRGB: (fun(self: Frame): number, number, number) }
ColorPickerFrame = nil

---@type Slider?
OpacitySliderFrame = nil

-- Forever and Classic only.
---@type Frame
LFGBrowseSearchEntryTooltip = nil

-- Forever only.
---@type Frame & { ScrollBox: table }
LFGWhoListFrame = nil

---@type Frame & { WhoListingTab?: Frame }
LFGParentFrame = nil

---@type Frame & { ScrollBox?: table }
WhoFrame = nil

---@type Frame
WhoListScrollFrame = nil

---@type Frame?
InspectFrame = nil

--
-- MARK: Units and the player
--

---@type fun(unit: string, school: number): number, number, number, number @Secret under `SecretWhenUnitIdentityRestricted`.
UnitResistance = nil

---@type (fun(unit: string): number, number)? @Not on classic and era. Secret under `SecretWhenUnitStatsRestricted`.
UnitDefenseSkill = nil

---@type (fun(unit: string): number)? @Classic only.
UnitPVPRank = nil

---@type (fun(rank: number, faction?: number): string?, number?)? @Classic only. The faction is 0 for Horde and 1 for Alliance, and the player's own when left out.
GetPVPRankInfo = nil

---@type (fun(): boolean)? @Not on classic and era.
RegionalUniqueNamesEnabled = nil

--
-- MARK: Talents and glyphs
--

---@type (fun(inspect?: boolean): number)? @Classic only.
GetNumTalentTabs = nil

---@type (fun(tab: number, inspect?: boolean): number)? @Classic only.
GetNumTalents = nil

---@type (fun(): number)? @Classic only, not era.
GetNumGlyphSockets = nil

---@type (fun(socket: number, group?: number, inspect?: boolean, unit?: string): boolean, number, number, number)? @Classic only, not era.
GetGlyphSocketInfo = nil

---@type number? @Appears with a LOD addon.
NUM_GLYPH_SLOTS = nil

--
-- MARK: Reputation
--

---@type (fun(): number)? @Classic only. Elsewhere it is `C_Reputation.GetNumFactions`.
GetNumFactions = nil

---@type (fun(index: number): string?, string?, number?, number?, number?, number?, boolean?, boolean?, boolean?, boolean?, boolean?, boolean?, boolean?, number?)? @Classic only.
GetFactionInfo = nil

---@type (fun(id: number): string?, string?, number?, number?, number?, number?, boolean?, boolean?, boolean?, boolean?, boolean?, boolean?, boolean?, number?)? @Classic only.
GetFactionInfoByID = nil

--
-- MARK: Skills
--

-- Not on classic and era.
---@type { GetNumSkillLines: (fun(): number)?, GetSkillLineInfo: (fun(index: number): table?)?, GetSkillLineInfoByID: (fun(id: number): table?)? }?
C_SkillInfo = nil
