-- dependencies: none (loads before the libraries, which use it when they load)

local addonName = ... ---@type string @The name of the addon.
local ns = select(2, ...) ---@class ns @The addon namespace.

-- Error boundary for optional background tracking. A failure in tracking must never interrupt a fight, so
-- errors are recorded here and passed to the game's error handler only once the player is out of combat. A
-- module that keeps failing stops for the rest of the session. A /reload starts it again.

---@class Safety
local Safety = {}
ns.Safety = Safety

local MAX_RECORDS = 24
local LOG_VERSION = 1
local MAX_LOG_ENTRIES = 32
local MAX_LOG_MESSAGE = 512
local MAX_LOG_STACK = 1024
local TRIP_ERRORS = 5
local TRIP_WINDOW_SECONDS = 60
local MAX_STACK_LINES = 8
local STOPPED_MESSAGE = "stopped for this session after repeated errors"
local UNPRINTABLE_MESSAGE = "<unprintable error>"

---@class SafetyLogEntry
---@field public module string
---@field public message string
---@field public count number
---@field public firstAt number
---@field public lastAt number
---@field public stack? string
---@field public gameVersion? string
---@field public addonVersion? string

---@class SafetyLog @The `RaiderIO_SafetyLog` saved variable, read by the desktop app.
---@field public version number
---@field public records SafetyLogEntry[]

local states = {} ---@type table<string, SafetyModuleState>
local records = {} ---@type SafetyRecord[]
local pending = {} ---@type SafetyRecord[] @Waiting for the fight to end.
local pendingFrame ---@type Frame?
local encounterEnded = false
local variablesLoaded = false
local savedLog ---@type SafetyLog?
local buildInfo ---@type { game: string, addon?: string }?

--- Errors raised near secret values can carry them, and most string operations on a secret throw. This runs
--- inside the error handler, where a throwing `__tostring` must not raise a second error.
---@param message any
---@return string
local function PlainMessage(message)
    if issecretvalue(message) then
        return "<secret error value>"
    end
    if type(message) == "string" then
        return message
    end
    local ok, text = pcall(tostring, message)
    return ok and text or UNPRINTABLE_MESSAGE
end

---@param ended? boolean @The `ENCOUNTER_END` event is proof enough, in case the game's answer hasn't updated yet.
---@return boolean
local function InFight(ended)
    if InCombatLockdown() then
        return true
    end
    return not ended and C_InstanceEncounter.IsEncounterInProgress()
end

---@param record SafetyRecord
local function Show(record)
    local text = format("Raider.IO %s: %s", record.module, record.message)
    if record.count > 1 then
        text = format("%s (x%d)", text, record.count)
    end
    if record.stack then
        text = format("%s\nWhere it happened:\n%s", text, record.stack)
    end
    -- This can run inside a message handler, and another addon's error handler must not raise a second error there.
    pcall(geterrorhandler(), text)
end

---@param event WowEvent
local function OnFightEvent(_, event)
    -- In a chain pull, the end of the last encounter says nothing about this one.
    if event == "ENCOUNTER_START" then
        encounterEnded = false
        return
    end
    -- Combat can outlast the encounter, and the game's answer may still lag when it ends, so the event is remembered.
    encounterEnded = encounterEnded or event == "ENCOUNTER_END"
    if InFight(encounterEnded) then
        return
    end
    encounterEnded = false
    local waiting = pending
    pending = {}
    for _, record in ipairs(waiting) do
        Show(record)
    end
    if pendingFrame then
        pendingFrame:UnregisterAllEvents()
    end
end

local function WatchForFightEnd()
    if not pendingFrame then
        pendingFrame = CreateFrame("Frame")
        pendingFrame:SetScript("OnEvent", OnFightEvent)
    end
    pendingFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
    pendingFrame:RegisterEvent("ENCOUNTER_END")
    pendingFrame:RegisterEvent("ENCOUNTER_START")
end

--- Shows the record now, or after the fight if the player is in one.
---@param record SafetyRecord
local function ShowWhenSafe(record)
    if not InFight() then
        Show(record)
        return
    end
    if #pending < MAX_RECORDS then
        pending[#pending + 1] = record
    end
    WatchForFightEnd()
end

--- Errors held back from the player would otherwise never be heard about, so they are also saved for the desktop.
--- SavedVariables arrive after this file runs, so the log opens once they have.
---@return SafetyLog?
local function OpenLog()
    if savedLog or not variablesLoaded then
        return savedLog
    end
    local log = _G.RaiderIO_SafetyLog ---@type SafetyLog?
    if type(log) ~= "table" or log.version ~= LOG_VERSION or type(log.records) ~= "table" then
        log = { version = LOG_VERSION, records = {} }
        _G.RaiderIO_SafetyLog = log
    end
    for i = #log.records, 1, -1 do
        local entry = log.records[i]
        if type(entry) ~= "table" or type(entry.module) ~= "string" or type(entry.message) ~= "string"
            or type(entry.count) ~= "number" or type(entry.lastAt) ~= "number" then
            table.remove(log.records, i)
        end
    end
    savedLog = log
    return log
end

---@return { game: string, addon?: string }
local function GetBuild()
    if not buildInfo then
        buildInfo = {
            game = GetBuildInfo(),
            addon = C_AddOns.GetAddOnMetadata(addonName, "Version"),
        }
    end
    return buildInfo
end

--- Cuts at a character boundary, so what is saved stays valid UTF-8.
---@param text string
---@param limit number
---@return string
local function Truncate(text, limit)
    if #text <= limit then
        return text
    end
    -- A character has at most three continuation bytes. A longer run isn't UTF-8, so it's cut where asked.
    for cut = limit, limit - 3, -1 do
        local nextByte = text:byte(cut + 1)
        if nextByte < 0x80 or nextByte >= 0xC0 then
            return text:sub(1, cut)
        end
    end
    return text:sub(1, limit)
end

--- Adds the record to the saved log, merging it into an entry with the same module and message.
---@param record SafetyRecord
local function SaveRecord(record)
    local log = OpenLog()
    if not log then
        return
    end
    local now = GetServerTime()
    local message = Truncate(record.message, MAX_LOG_MESSAGE)
    local entries = log.records
    local entry ---@type SafetyLogEntry?
    for _, existing in ipairs(entries) do
        if existing.module == record.module and existing.message == message then
            entry = existing
            break
        end
    end
    if not entry then
        while #entries >= MAX_LOG_ENTRIES do
            local oldest = 1
            for i = 2, #entries do
                if entries[i].lastAt < entries[oldest].lastAt then
                    oldest = i
                end
            end
            table.remove(entries, oldest)
        end
        local build = GetBuild()
        entry = {
            module = record.module,
            message = message,
            count = 0,
            firstAt = now,
            lastAt = now,
            stack = record.stack and Truncate(record.stack, MAX_LOG_STACK) or nil,
            gameVersion = build.game,
            addonVersion = build.addon,
        }
        entries[#entries + 1] = entry
    end
    entry.count, entry.lastAt = entry.count + record.count, now
    record.saved = entry
end

---@return string?
local function GetStack()
    return debugstack(4, MAX_STACK_LINES, 0)
end

--- Returns the record if this is the first time the message was seen. A repeat stays cheap, because an error
--- can repeat on every event of a fight.
---@param moduleName string
---@param message string
---@param withStack? boolean
---@return SafetyRecord?
local function Record(moduleName, message, withStack)
    for _, record in ipairs(records) do
        if record.module == moduleName and record.message == message then
            record.count = record.count + 1
            if record.saved then
                record.saved.count = record.saved.count + 1
                record.saved.lastAt = GetServerTime()
            end
            return
        end
    end
    if #records >= MAX_RECORDS then
        table.remove(records, 1)
    end
    ---@class SafetyRecord
    ---@field public saved? SafetyLogEntry @The saved log entry, once SavedVariables are available.
    local record = {
        module = moduleName,
        message = message,
        stack = withStack and GetStack() or nil,
        count = 1,
    }
    records[#records + 1] = record
    SaveRecord(record)
    return record
end

--- Records the message and shows it when safe, unless it's a repeat.
---@param moduleName string
---@param message string
---@param withStack? boolean
local function Notify(moduleName, message, withStack)
    local record = Record(moduleName, message, withStack)
    if record then
        ShowWhenSafe(record)
    end
end

do

    local frame = CreateFrame("Frame")
    frame:RegisterEvent("ADDON_LOADED")
    frame:SetScript("OnEvent", function(_, _, loaded)
        if loaded ~= addonName then
            return
        end
        frame:UnregisterAllEvents()
        variablesLoaded = true
        for _, record in ipairs(records) do
            if not record.saved then
                SaveRecord(record)
            end
        end
    end)

end

--- Each cleanup is the module's own code. One failing must not keep the others from releasing what they hold.
---@param moduleName string
---@param cleanup function
local function RunCleanup(moduleName, cleanup)
    local ok, issue = pcall(cleanup)
    if not ok then
        Notify(moduleName, PlainMessage(issue))
    end
end

---@param state SafetyModuleState
local function Trip(state)
    state.tripped = true
    Notify(state.name, STOPPED_MESSAGE)
    local cleanups = state.cleanups
    state.cleanups = {}
    for _, cleanup in ipairs(cleanups) do
        RunCleanup(state.name, cleanup)
    end
end

---@param moduleName string
---@return SafetyModuleState
local function GetState(moduleName)
    local state = states[moduleName]
    if state then
        return state
    end
    ---@class SafetyModuleState
    ---@field public handler fun(message: any) @The `xpcall` message handler for this module.
    state = {
        name = moduleName,
        tripped = false,
        errors = 0,
        windowStart = 0,
        windowErrors = 0,
        cleanups = {}, ---@type function[] @Run once if the module stops.
    }
    function state.handler(rawMessage)
        state.errors = state.errors + 1
        Notify(moduleName, PlainMessage(rawMessage), true)
        local now = GetTime()
        if now - state.windowStart > TRIP_WINDOW_SECONDS then
            state.windowStart, state.windowErrors = now, 0
        end
        state.windowErrors = state.windowErrors + 1
        if state.windowErrors >= TRIP_ERRORS and not state.tripped then
            Trip(state)
        end
    end
    states[moduleName] = state
    return state
end

--- Passes on the results of a call that succeeded, and nothing after an error.
---@param ok boolean
---@param ... any
local function Finish(ok, ...)
    if ok then
        return ...
    end
end

--- Records an error from code outside the boundary, such as a shared event handler, without ever stopping it.
---@param moduleName string
---@param rawMessage any
function Safety.Report(moduleName, rawMessage)
    local state = GetState(moduleName)
    state.errors = state.errors + 1
    Notify(moduleName, PlainMessage(rawMessage), true)
end

--- Runs `fn` inside the boundary. Returns its results, or nothing after an error or once the module stopped.
---@param moduleName string
---@param fn function
---@param ... any
function Safety.Run(moduleName, fn, ...)
    local state = GetState(moduleName)
    if state.tripped then
        return
    end
    return Finish(xpcall(fn, state.handler, ...))
end

--- Returns `fn` guarded by the boundary, for frame scripts, hooks and timers.
---@generic F: function
---@param moduleName string
---@param fn F
---@return F
function Safety.Wrap(moduleName, fn)
    local state = GetState(moduleName)
    return function(...)
        if state.tripped then
            return
        end
        return Finish(xpcall(fn, state.handler, ...))
    end
end

--- Runs once if the module stops, to release what would otherwise keep costing time, such as OnUpdate scripts.
---@param moduleName string
---@param cleanup function
function Safety.OnTrip(moduleName, cleanup)
    local state = GetState(moduleName)
    if state.tripped then
        RunCleanup(moduleName, cleanup)
    else
        state.cleanups[#state.cleanups + 1] = cleanup
    end
end

--- Stops a module now, as repeated errors would, for a module that can't work without another.
---@param moduleName string
function Safety.Stop(moduleName)
    local state = GetState(moduleName)
    if not state.tripped then
        Trip(state)
    end
end

--- Guards a module's lifecycle. If it stops, it's marked disabled so callers stop relying on it, and its own
--- teardown runs, which guarding would otherwise turn into a no-op.
---@param moduleName string
---@param module Module
function Safety.GuardLifecycle(moduleName, module)
    local disable = module.OnDisable
    module.OnLoad = Safety.Wrap(moduleName, module.OnLoad)
    module.OnEnable = Safety.Wrap(moduleName, module.OnEnable)
    module.OnDisable = Safety.Wrap(moduleName, disable)
    Safety.OnTrip(moduleName, function()
        module:SetEnabled(false)
        disable(module)
    end)
end

--- Stops a module's frame if the module stops, so its events and OnUpdate script no longer cost time. Every
--- script the frame is given runs inside the boundary, so call sites stay plain.
---@param moduleName string
---@param frame Frame
function Safety.GuardFrame(moduleName, frame)
    local setScript = frame.SetScript
    frame.SetScript = function(self, script, fn)
        return setScript(self, script, fn and Safety.Wrap(moduleName, fn))
    end
    Safety.OnTrip(moduleName, function()
        frame.SetScript = setScript
        frame:UnregisterAllEvents()
        frame:SetScript("OnUpdate", nil)
        frame:Hide()
        -- Nothing would advance or hide this frame again, so nothing may show it either.
        frame.Show = function() end
    end)
end

---@class SafetyTimers @A stand-in for `C_Timer` whose callbacks run inside the boundary.
---@field public After fun(seconds: number, callback: fun())
---@field public NewTicker fun(seconds: number, callback: fun(self: FunctionContainer), iterations?: number): FunctionContainer

---@param moduleName string
---@return SafetyTimers
function Safety.Timers(moduleName)
    return {
        After = function(seconds, fn)
            C_Timer.After(seconds, Safety.Wrap(moduleName, fn))
        end,
        NewTicker = function(seconds, fn, iterations)
            return C_Timer.NewTicker(seconds, Safety.Wrap(moduleName, fn), iterations)
        end,
    }
end

--- Returns a stand-in for `hooksecurefunc` whose hooks run inside the boundary.
---@param moduleName string
---@return fun(tableOrName: table|string, nameOrHook: string|function, hook?: function)
function Safety.Hooks(moduleName)
    return function(tableOrName, nameOrHook, hook)
        if hook ~= nil then
            return hooksecurefunc(tableOrName --[[@as table]], nameOrHook --[[@as string]], Safety.Wrap(moduleName, hook))
        end
        return hooksecurefunc(tableOrName --[[@as string]], Safety.Wrap(moduleName, nameOrHook --[[@as function]]))
    end
end

---@class SafetyCallback @A view of the callback module whose registered handlers run inside the boundary.
---@field public RegisterEvent fun(self: SafetyCallback, callbackFunc: CallbackModuleFunction, ...: CallbackModuleEvent)
---@field public RegisterEventOnce fun(self: SafetyCallback, callbackFunc: CallbackModuleFunction, ...: CallbackModuleEvent)
---@field public RegisterUnitEvent fun(self: SafetyCallback, callbackFunc: CallbackModuleFunction, event: WowEvent, ...: string)
---@field public UnregisterEvent fun(self: SafetyCallback, callbackFunc: CallbackModuleFunction, ...: CallbackModuleEvent)
---@field public UnregisterCallback fun(self: SafetyCallback, callbackFunc: CallbackModuleFunction)
---@field public SendEvent fun(self: SafetyCallback, event: CallbackModuleEvent, ...: any)

---@param moduleName string
---@param callback CallbackModule
---@return CallbackModule @A drop-in for the callback module, implementing the methods of `SafetyCallback`.
function Safety.GuardCallback(moduleName, callback)
    -- One guard per handler, so a later unregister finds it. Handlers here live as long as the session.
    local wrapped = {} ---@type table<function, function>

    ---@param fn CallbackModuleFunction
    ---@return CallbackModuleFunction
    local function Guarded(fn)
        if type(fn) ~= "function" then
            return fn -- the callback module reports the invalid argument
        end
        local guarded = wrapped[fn]
        if not guarded then
            guarded = Safety.Wrap(moduleName, fn)
            wrapped[fn] = guarded
        end
        return guarded
    end

    ---@type SafetyCallback
    local view = {
        RegisterEvent = function(_, fn, ...) return callback:RegisterEvent(Guarded(fn), ...) end,
        RegisterEventOnce = function(_, fn, ...) return callback:RegisterEventOnce(Guarded(fn), ...) end,
        RegisterUnitEvent = function(_, fn, ...) return callback:RegisterUnitEvent(Guarded(fn), ...) end,
        UnregisterEvent = function(_, fn, ...) return callback:UnregisterEvent(Guarded(fn), ...) end,
        UnregisterCallback = function(_, fn) return callback:UnregisterCallback(Guarded(fn)) end,
        SendEvent = function(_, ...) return callback:SendEvent(...) end,
    }
    return view --[[@as CallbackModule]]
end

--- Whether this client lets addons register `event`. Trying a forbidden registration shows the player the
--- "blocked from an action" popup even inside `pcall`, so callers must ask first.
---@param event WowEvent
---@return boolean
function Safety.CanRegisterEvent(event)
    if event ~= "COMBAT_LOG_EVENT_UNFILTERED" then
        return true
    end
    local interface = select(4, GetBuildInfo())
    -- Forbidden since Midnight, and on Forever, which shares its restrictions.
    return not (interface >= 120000 or (interface >= 16000 and interface < 20000))
end

---@param moduleName string
---@return boolean
function Safety.IsTripped(moduleName)
    local state = states[moduleName]
    return state ~= nil and state.tripped
end

--- Read-only diagnostics for `/rio safety`.
---@return SafetyRecord[] records, table<string, { errors: number, tripped: boolean }> summary
function Safety.GetDiagnostics()
    local summary = {} ---@type table<string, { errors: number, tripped: boolean }>
    for name, state in pairs(states) do
        summary[name] = { errors = state.errors, tripped = state.tripped }
    end
    return records, summary
end
