-- dependencies: coreutil, validate

local ns = select(2, ...) ---@class ns @The addon namespace.

local issecretvalue = ns.coreutil.issecretvalue
local GetInteger = ns.validate.GetInteger

-- Passive sender evidence. This never queues optical traffic or changes delivery.
local MAX_ENTRIES, MAX_HEX_BYTES = 1024, 1024 * 1024
local MAX_MESSAGE_BYTES, MAX_SAFE_INTEGER = 65535, 9007199254740991

-- The only detail fields an entry keeps. Anything else a caller passes is ignored.
---@type string[]
local DETAIL_FIELDS = {
    "sessionId",
    "messageId",
    "offset",
    "length",
    "total",
    "ageMs",
    "cycle",
    "referenceAt",
    "storedCrc",
    "computedCrc",
    "crcMatches",
    "kind",
    "eventType",
    "stream",
    "serial",
    "index",
    "count",
    "key",
    "reason",
    "queued",
    "dropped",
}

---@class BeaconDebugEntry @One journal line. Also carries the `DETAIL_FIELDS` the caller supplied.
---@field public sequence number
---@field public loadSequence number
---@field public stage string
---@field public serverTime number
---@field public monotonicTime number
---@field public bytes? string @The traced bytes as lowercase hex.
---@field [string] string|number|boolean

---@class BeaconDebugJournal @The `RaiderIO_BeaconDebug` SavedVariable: a ring buffer of entries.
---@field public version 1
---@field public first number @Index of the oldest entry.
---@field public count number
---@field public entries table<number, BeaconDebugEntry>
---@field public nextSequence number
---@field public dropped number
---@field public loadSequence number
---@field public hexBytes number @Total length of all `bytes`.
---@field public maxEntries number
---@field public maxHexBytes number
---@field public error? string
---@field public failed? boolean

--- Copies the known detail fields, keeping only plain finite values and capping strings at 256 bytes.
---@param target BeaconDebugEntry
---@param details? LibClientBeaconTraceDetails|BeaconDebugEntry @A trace's details, or a saved entry. Nothing in it is trusted.
local function CopyDetails(target, details)
    for _, key in ipairs(DETAIL_FIELDS) do
        local value = details and details[key]
        if not issecretvalue(value) then
            if type(value) == "string" then
                target[key] = value:sub(1, 256)
            elseif type(value) == "boolean" or type(value) == "number" and value == value and abs(value) < math.huge then
                target[key] = value
            end
        end
    end
end

---@return BeaconDebugJournal
local function EmptyJournal()
    return {
        version = 1,
        first = 1,
        count = 0,
        entries = {},
        nextSequence = 1,
        dropped = 0,
        loadSequence = 0,
        hexBytes = 0,
        maxEntries = MAX_ENTRIES,
        maxHexBytes = MAX_HEX_BYTES,
    }
end

--- Copies a valid saved journal, compacted to start at index 1. One invalid entry rejects the whole journal.
---@param saved? BeaconDebugJournal @The SavedVariable as the game loaded it. Nothing in it is trusted until checked here.
---@return BeaconDebugJournal? journal
local function Restore(saved)
    if type(saved) ~= "table"
        or saved.version ~= 1
        or type(saved.entries) ~= "table"
        or not GetInteger(saved.first, 1, MAX_ENTRIES)
        or not GetInteger(saved.count, 0, MAX_ENTRIES)
        or not GetInteger(saved.nextSequence, 1, MAX_SAFE_INTEGER)
        or not GetInteger(saved.dropped, 0, MAX_SAFE_INTEGER)
        or not GetInteger(saved.loadSequence, 0, MAX_SAFE_INTEGER) then
        return nil
    end
    local restored = EmptyJournal()
    restored.nextSequence, restored.dropped, restored.loadSequence = saved.nextSequence, saved.dropped, saved.loadSequence
    for offset = 0, saved.count - 1 do
        local entry = saved.entries[(saved.first + offset - 1) % MAX_ENTRIES + 1] ---@type BeaconDebugEntry? @A saved entry; checked field by field.
        if type(entry) ~= "table"
            or type(entry.stage) ~= "string"
            or #entry.stage > 64
            or not GetInteger(entry.sequence, 1, saved.nextSequence - 1)
            or not GetInteger(entry.loadSequence, 1, saved.loadSequence)
            or not GetInteger(entry.serverTime, 0, MAX_SAFE_INTEGER)
            or type(entry.monotonicTime) ~= "number"
            or issecretvalue(entry.monotonicTime)
            or not (entry.monotonicTime >= 0 and entry.monotonicTime < math.huge)
            or (
                entry.bytes ~= nil
                and (
                    type(entry.bytes) ~= "string"
                    or #entry.bytes > MAX_MESSAGE_BYTES * 2
                    or #entry.bytes % 2 ~= 0
                    or entry.bytes:find("[^0-9a-f]")
                )
            ) then
            return nil
        end
        ---@type BeaconDebugEntry
        local copy = {
            sequence = entry.sequence,
            loadSequence = entry.loadSequence,
            stage = entry.stage,
            serverTime = entry.serverTime,
            monotonicTime = entry.monotonicTime,
            bytes = entry.bytes,
        }
        CopyDetails(copy, entry)
        restored.entries[#restored.entries + 1] = copy
        restored.hexBytes = restored.hexBytes + (entry.bytes and #entry.bytes or 0)
        if restored.hexBytes > MAX_HEX_BYTES then
            return nil
        end
    end
    restored.count = #restored.entries
    return restored
end

---@alias BeaconDebugTrace fun(stage: string, bytes?: string, details?: LibClientBeaconTraceDetails)

--- Creates this load's trace journal, or nothing when `beaconDebug` is off in the client config.
---@return BeaconDebugTrace? trace
function ns.CreateBeaconDebug()
    local config = ns:GetClientConfig()
    if type(config) ~= "table" or config.beaconDebug ~= true then
        return nil
    end

    local journal ---@type BeaconDebugJournal?
    local loadSequence ---@type number
    local failed = false

    --- Adds one entry, dropping the oldest entries until it fits.
    ---@param current BeaconDebugJournal
    ---@param stage string
    ---@param bytes? string
    ---@param details? LibClientBeaconTraceDetails
    local function Append(current, stage, bytes, details)
        local hex = bytes and (bytes:gsub(".", function(char)
            return format("%02x", char:byte())
        end)) or nil
        local size = hex and #hex or 0
        while current.count >= MAX_ENTRIES or current.hexBytes + size > MAX_HEX_BYTES do
            local old = current.entries[current.first]
            current.hexBytes = current.hexBytes - (old.bytes and #old.bytes or 0)
            current.entries[current.first] = nil
            current.first = current.first % MAX_ENTRIES + 1
            current.count = current.count - 1
            current.dropped = current.dropped + 1
        end
        ---@type BeaconDebugEntry
        local entry = {
            sequence = current.nextSequence,
            loadSequence = loadSequence,
            stage = stage,
            serverTime = GetServerTime(),
            monotonicTime = GetTime(),
            bytes = hex,
        }
        CopyDetails(entry, details)
        local index = (current.first + current.count - 1) % MAX_ENTRIES + 1
        current.entries[index] = entry
        current.count, current.hexBytes = current.count + 1, current.hexBytes + size
        current.nextSequence = current.nextSequence + 1
    end

    ---@type BeaconDebugTrace
    local function Record(stage, bytes, details)
        local current = journal
        if not current then
            -- WoW assigns SavedVariables after this file runs, so read them on first use.
            local saved = RaiderIO_BeaconDebug
            local restored = Restore(saved)
            local reset = saved ~= nil and not restored
            current = restored or EmptyJournal()
            journal = current
            current.loadSequence = current.loadSequence + 1
            loadSequence = current.loadSequence
            RaiderIO_BeaconDebug = current
            Append(current, "start", nil, reset and { reason = "invalid saved journal" } or nil)
        end
        if bytes and (type(bytes) ~= "string" or #bytes > MAX_MESSAGE_BYTES) then
            Append(current, "trace-dropped", nil, { reason = "invalid or oversized trace bytes" })
            current.dropped = current.dropped + 1
            return
        end
        Append(current, stage, bytes, details)
    end

    -- One protection boundary for all callers, including login/logout. A diagnostic
    -- failure disables only this load's tracing and must never strand optical delivery.
    return function(...)
        if failed then
            return
        end
        local ok = pcall(Record, ...)
        if not ok then
            failed = true
            local current = journal or EmptyJournal()
            journal = current
            current.error = "Beacon debug disabled because its journal could not be written."
            current.failed = true
            RaiderIO_BeaconDebug = current
            pcall(ns.PrintWithAddonPrefix, current.error)
        end
    end
end
