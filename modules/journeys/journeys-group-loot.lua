-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

-- Epic and better items that a group member received from a dungeon or raid encounter. The loot event carries no
-- quality, and the item may not be cached yet, so each drop waits in the saved state until its quality reads.

---@alias JourneyGroupLootOrigin JourneyHistoryOrigin @A history origin as `JourneyJournal.HistoryOrigin` builds it.

---@class JourneyGroupLootPending @A drop that waits for its item quality.
---@field public guid string @The character that saw the drop.
---@field public scopeId string
---@field public context JourneyContext
---@field public historyOrigin? JourneyGroupLootOrigin
---@field public itemId number
---@field public encounterId number
---@field public quantity number
---@field public recipientName string

---@class JourneyGroupLootProof @The evidence sent with a `group_item_dropped` observation.
---@field public quality number
---@field public recipientName string
---@field public encounterId number
---@field public quantity number
---@field public groupDrop boolean

---@class JourneyGroupLoot
local groupLoot = {}
ns.JourneyGroupLoot = groupLoot

local MIN_QUALITY, MAX_QUALITY, MAX_PENDING = 4, 8, 32


local Known = ns.validate.IsKnown
local GetInteger = ns.validate.GetInteger

local Read = ns.validate.ReadKnown

---@param value any @Untrusted.
---@return boolean @Whether `value` is a readable whole number above zero.
---@guard value is number
local function Number(value)
    return GetInteger(value, 1, 9007199254740991 - 1) ~= nil
end

---@param value any @Untrusted.
---@return string? name @The value when it is a readable name of 1 to 128 bytes without control characters.
---@guard value is string
local function Name(value)
    return Known(value) and type(value) == "string" and #value > 0 and #value <= 128
        and not value:find("[%z\1-\31\127]") and value or nil
end

---@param recipient? string
---@return boolean @Whether a member of the player's party or raid has this name, with or without the realm.
local function GroupMember(recipient)
    local count = Read(GetNumGroupMembers)
    if not Name(recipient) or not Number(count) or count < 2 or count > 40 then return false end
    local raid = IsInRaid()
    if not Known(raid) then return false end
    raid = raid == true
    for index = raid and 1 or 0, raid and count or count - 1 do
        local unit = index == 0 and "player" or (raid and "raid" .. index or "party" .. index)
        local name, realm = Read(UnitName, unit)
        if Name(name) and (recipient == name or Name(realm) and recipient == name .. "-" .. realm) then
            return true
        end
    end
    return false
end

--- Checks the saved pending drops as the game loaded them, and creates the list when there is none.
---@param state JourneyCharacterState
---@param guid string
---@return boolean
function groupLoot.Validate(state, guid)
    if state.pendingGroupLoot == nil then state.pendingGroupLoot = {} end
    if type(state.pendingGroupLoot) ~= "table" then return false end
    local count = 0
    for key, pending in pairs(state.pendingGroupLoot) do
        count = count + 1
        if type(key) ~= "string" or #key > 100 or type(pending) ~= "table" or pending.guid ~= guid
            or type(pending.scopeId) ~= "string" or type(pending.context) ~= "table"
            or not Number(pending.context.occurredAt) or not Number(pending.itemId)
            or not Number(pending.encounterId) or not Number(pending.quantity) or not Name(pending.recipientName)
            or pending.historyOrigin ~= nil and (type(pending.historyOrigin) ~= "table"
                or pending.historyOrigin.version ~= 1 or pending.historyOrigin.kind ~= "event"
                or pending.historyOrigin.occurredAt ~= pending.context.occurredAt) then
            return false
        end
    end
    return count <= MAX_PENDING
end

--- Reports one pending drop once its quality reads, and drops it when it is below epic.
---@param current JourneyInstance
---@param key string
---@return boolean changed @Whether the drop left the pending list.
local function FinishOne(current, key)
    local pending = current.state.pendingGroupLoot[key]
    if not pending or pending.guid ~= current.guid or not current.semantic then return false end
    local itemName, _, quality = Read(C_Item.GetItemInfo, pending.itemId)
    if not Number(quality) and quality ~= 0 then return false end
    if quality < MIN_QUALITY or quality > MAX_QUALITY then
        current.state.pendingGroupLoot[key] = nil
        return true
    end
    local origin = pending.historyOrigin
    if origin and (not current.historyOrigin or not current.saved.source
        or origin.installId ~= current.saved.source.installId or origin.epoch ~= current.saved.source.epoch) then
        origin = nil
    end
    ---@type JourneyGroupLootProof
    local proof = { quality = quality, recipientName = pending.recipientName,
        encounterId = pending.encounterId, quantity = pending.quantity, groupDrop = true }
    local emitted, reason = current:Observe("group_item_dropped", pending.itemId, quality,
        pending.context, false, pending.scopeId, Name(itemName), proof, origin)
    if emitted or not reason then
        current.state.pendingGroupLoot[key] = nil
        return true
    end
    return false
end

--- Retries the pending drops, or only those of one item once the client has cached it.
---@param current? JourneyInstance
---@param itemId? number
---@return boolean changed
function groupLoot.Finish(current, itemId)
    if not current or type(current.state.pendingGroupLoot) ~= "table" then return false end
    local changed = false
    for key, pending in pairs(current.state.pendingGroupLoot) do
        if itemId == nil or pending.itemId == itemId then
            changed = FinishOne(current, key) or changed
        end
    end
    return changed
end

--- Takes one `ENCOUNTER_LOOT_RECEIVED`, when the catalog has a group loot rule.
---@param current? JourneyInstance
---@param context JourneyContext
---@param historyOrigin? JourneyGroupLootOrigin
---@param encounterId number
---@param itemId number
---@param _ string @The item link, which is not kept.
---@param quantity number
---@param recipient string @The player who received the item.
---@return boolean changed
---@return string? issue @Why the drop could not be kept.
function groupLoot.Capture(current, context, historyOrigin, encounterId, itemId, _, quantity, recipient)
    if not current or not current.semantic or not Number(encounterId) or not Number(itemId)
        or not Number(quantity) or type(context) ~= "table" or not Number(context.occurredAt)
        or not GroupMember(recipient) then return false end
    local _, instanceType = Read(GetInstanceInfo)
    if instanceType ~= "party" and instanceType ~= "raid" then return false end
    local enabled = false
    for _, rule in ipairs(current.catalog.rules) do
        if rule.source == "group_item_dropped" then enabled = true; break end
    end
    if not enabled then return false end
    local pending = current.state.pendingGroupLoot
    local count = 0
    for _ in pairs(pending) do count = count + 1 end
    if count >= MAX_PENDING then return false, "Journey group loot quality queue is full" end
    local prefix = tostring(context.occurredAt) .. ":" .. tostring(encounterId) .. ":" .. tostring(itemId)
    local suffix, key = 1, nil ---@type number, string
    repeat
        key = prefix .. ":" .. tostring(suffix)
        suffix = suffix + 1
    until not pending[key]
    pending[key] = { guid = current.guid, scopeId = current.scopeId, context = context,
        historyOrigin = historyOrigin, itemId = itemId, encounterId = encounterId,
        quantity = quantity, recipientName = recipient }
    FinishOne(current, key)
    return true
end
