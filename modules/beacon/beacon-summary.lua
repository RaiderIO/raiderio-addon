-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

local GetInteger = ns.validate.GetInteger

-- Small sender totals for support. No payload, character, or packet bytes are retained.
local MAX_LOADS, MAX_SESSIONS, MAX_COUNT, MAX_TIME = 8, 4, 1000000000, 4294967295
local MAX_EVENT_TYPE, MAX_KIND = 6, 2

---@alias BeaconSummaryStage "attempted"|"queued"|"built"|"firstPass"|"completed"|"rejected"|"interrupted"|"duplicate"|"superseded"|"coalesced"

---@type table<string, true>
local STAGES = {
    attempted = true, queued = true, built = true, firstPass = true,
    completed = true, rejected = true, interrupted = true,
    duplicate = true, superseded = true, coalesced = true,
}

-- Counter keys: `e<eventType>` for events, `s<kind>` for other messages.
local KEYS = {} ---@type table<string, true>
for eventType = 1, MAX_EVENT_TYPE do
    KEYS["e" .. eventType] = true
end
for kind = 0, MAX_KIND do
    KEYS["s" .. kind] = true
end

---@class BeaconSummaryLoad @The totals of one addon load.
---@field public startedAt number @Server time.
---@field public lastAt number @Server time of the latest counted stage.
---@field public logoutAt? number
---@field public sessions? number[] @At most `MAX_SESSIONS`. Nil until the first session, so the JSON export never emits an empty array.
---@field public sessionsTruncated? boolean
---@field public counters? table<string, table<BeaconSummaryStage, number>> @Count by counter key and stage.

---@class BeaconSummary @The `RaiderIO_BeaconSummary` SavedVariable.
---@field public version 1
---@field public evicted number @Loads dropped to stay within `MAX_LOADS`.
---@field public loads BeaconSummaryLoad[] @Oldest first. The last one is the current load.
---@field public reset? boolean @The saved table was unusable and has been replaced.
---@field public savedAt? number
---@field public failed? boolean

---@param load BeaconSummaryLoad
---@param session? number @Not trusted: only a whole number from 1 to `MAX_TIME` is added.
local function AddSession(load, session)
    if not GetInteger(session, 1, MAX_TIME) then
        return
    end
    local sessions = load.sessions
    if sessions then
        for _, existing in ipairs(sessions) do
            if existing == session then
                return
            end
        end
        if #sessions >= MAX_SESSIONS then
            load.sessionsTruncated = true
            return
        end
    else
        sessions = {}
        load.sessions = sessions
    end
    sessions[#sessions + 1] = session
end

--- Copies the valid parts of the saved summary. Nothing from the saved table is kept by reference.
---@param saved? BeaconSummary @The SavedVariable as the game loaded it. Nothing in it is trusted until checked here.
---@return BeaconSummary
local function Restore(saved)
    local result = { version = 1, evicted = 0, loads = {} } ---@type BeaconSummary
    if type(saved) ~= "table" or saved.version ~= 1 or type(saved.loads) ~= "table" then
        result.reset = saved ~= nil or nil
        return result
    end
    if GetInteger(saved.evicted, 0, MAX_COUNT) then
        result.evicted = saved.evicted
    end
    local total = #saved.loads
    for index = total - MAX_LOADS + 1, total do
        local entry = saved.loads[index] ---@type BeaconSummaryLoad? @A saved load; checked field by field.
        if type(entry) == "table" then
            ---@type BeaconSummaryLoad
            local copy = {
                startedAt = GetInteger(entry.startedAt, 0, MAX_TIME) or 0,
                lastAt = GetInteger(entry.lastAt, 0, MAX_TIME) or 0,
                sessionsTruncated = entry.sessionsTruncated == true or nil,
            }
            if GetInteger(entry.logoutAt, 0, MAX_TIME) then
                copy.logoutAt = entry.logoutAt
            end
            if type(entry.sessions) == "table" then
                for _, session in ipairs(entry.sessions) do
                    AddSession(copy, session)
                end
            end
            if type(entry.counters) == "table" then
                for key, values in pairs(entry.counters) do
                    if KEYS[key] and type(values) == "table" then
                        for stage, value in pairs(values) do
                            if STAGES[stage] and GetInteger(value, 0, MAX_COUNT) then
                                copy.counters = copy.counters or {}
                                copy.counters[key] = copy.counters[key] or {}
                                copy.counters[key][stage] = value
                            end
                        end
                    end
                end
            end
            result.loads[#result.loads + 1] = copy
        end
    end
    -- This load takes the last slot, so one fewer prior load is retained.
    if #result.loads >= MAX_LOADS then
        table.remove(result.loads, 1)
    end
    result.evicted = min(MAX_COUNT, result.evicted + total - #result.loads)
    return result
end

---@alias BeaconSummaryObserve fun(stage: BeaconSummaryStage|"logout", eventType?: number, kind?: number, session?: number)

--- Creates this load's counter. Call the result once per stage a message reaches, and with `"logout"` when the player logs out.
---@return BeaconSummaryObserve
function ns.CreateBeaconSummary()
    -- Counters derive their own window from monotonic time: ns.FrameServerTime caches one
    -- GetServerTime() per rendered frame for the payload clock, and observing must not
    -- decide the second that cache hands a later reader.
    local startedAt, startedMonotonic = GetServerTime(), GetTime()
    local saved ---@type BeaconSummary?
    local current ---@type BeaconSummaryLoad
    local failed = false

    -- WoW assigns SavedVariables after this file runs, so read them on first use.
    ---@return BeaconSummary
    local function Ensure()
        if saved then
            return saved
        end
        local restored = Restore(RaiderIO_BeaconSummary)
        current = { startedAt = startedAt, lastAt = startedAt }
        restored.loads[#restored.loads + 1] = current
        saved = restored
        RaiderIO_BeaconSummary = restored
        RaiderIO_BeaconSummaryExport = nil ---@type string? The JSON form, written at logout.
        return restored
    end

    ---@type BeaconSummaryObserve
    local function Write(stage, eventType, kind, session)
        local summary = Ensure()
        local now = startedAt + floor(max(0, GetTime() - startedMonotonic))
        if GetInteger(now, 0, MAX_TIME) then
            current.lastAt = now
        end
        AddSession(current, session)
        if stage == "logout" then
            current.logoutAt = GetInteger(GetServerTime(), 0, MAX_TIME) or current.lastAt
            summary.savedAt = current.logoutAt
            RaiderIO_BeaconSummaryExport = ns:GetModule("JSON"):TableToJSON(summary)
            return
        end
        if not STAGES[stage] then
            return
        end
        local key ---@type string?
        if GetInteger(eventType, 1, MAX_EVENT_TYPE) then
            key = "e" .. eventType
        elseif GetInteger(kind, 0, MAX_KIND) then
            key = "s" .. kind
        end
        if not key then
            return
        end
        local counters = current.counters or {}
        current.counters = counters
        local counts = counters[key] or {}
        counters[key] = counts
        counts[stage] = min(MAX_COUNT, (counts[stage] or 0) + 1)
    end

    -- A support counter must never interrupt optical delivery. As with the debug
    -- journal, one failure disables only this load's counters.
    return function(...)
        if failed then
            return
        end
        if not pcall(Write, ...) then
            failed = true
            if saved then
                saved.failed = true
            end
        end
    end
end
