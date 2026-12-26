-- dependencies: validate

local ns = select(2, ...) ---@class ns @The addon namespace.

-- The journal owns delivery; this module retains only the five failures needed to
-- recover a night's progress when the desktop missed individual optical messages.
---@class JourneyBossAttemptsPull @The encounter that started and has not ended yet.
---@field public encounterId number
---@field public difficultyId number
---@field public instanceMapId number
---@field public startedAt number @`GetTimePreciseSec` at the start.

---@class JourneyBossAttemptsEvidence @What an ended encounter proves, for the journal to attach to its fact.
---@field public instanceMapId number
---@field public difficultyId number
---@field public endedAtServerSeconds number
---@field public durationMs? number @Only when this load also saw the encounter start.
---@field [string] number @`failedAt1` to `failedAt5`: the retained failures before a kill, oldest first.

---@class JourneyBossAttempts
local owner = {}
ns.JourneyBossAttempts = owner

local MIN_FAILURE_MS, IDLE_SECONDS = 30000, 2 * 60 * 60
local MAX_KEYS, MAX_TIMES = 128, 5
local pull ---@type JourneyBossAttemptsPull?

local Known = ns.validate.IsKnown
local GetInteger = ns.validate.GetInteger

---@param value any @Untrusted.
---@return boolean @Whether `value` is a readable whole number from 0 up.
---@guard value is number
local function Integer(value)
    return GetInteger(value, 0, 9007199254740991) ~= nil
end

---@return number? seconds @The precise clock, or nothing when it is unreadable.
local function Clock()
    local value = GetTimePreciseSec()
    return Known(value) and type(value) == "number" and value >= 0 and value < math.huge and value or nil
end

---@return number? instanceMapId @Only inside a dungeon or raid.
local function Instance()
    local _, kind, _, _, _, _, _, map = GetInstanceInfo()
    if Known(kind) and (kind == "raid" or kind == "party") and Integer(map) and map > 0 then
        return map
    end
end

--- Checks the saved `state.bossAttempts` as the game loaded it.
---@param saved any @Untrusted.
---@return boolean
function owner.Validate(saved)
    if saved == nil then return true end
    if type(saved) ~= "table" or type(saved.scopeId) ~= "string" or type(saved.failures) ~= "table" then return false end
    local count = 0
    ---@param key any
    ---@param times any
    for key, times in pairs(saved.failures) do
        count = count + 1
        if count > MAX_KEYS or type(key) ~= "string" or not key:match("^%d+:%d+:%d+$")
            or type(times) ~= "table" or #times == 0 or #times > MAX_TIMES then return false end
        local previous ---@type number?
        ---@param at any
        for _, at in ipairs(times) do
            if not Integer(at) or previous and at <= previous then return false end
            previous = at
        end
    end
    return true
end

--- Forgets the encounter in progress.
function owner.Reset()
    pull = nil
end

--- Follows one encounter event. A long failure is retained; a kill reports and clears the failures before it.
---@param state? JourneyCharacterState
---@param scopeId? string
---@param event string @`ENCOUNTER_START` or `ENCOUNTER_END`.
---@param encounterId number
---@param difficultyId number
---@param success? number @`ENCOUNTER_END` only: 1 for a kill, 0 for a wipe.
---@param endedAt? number @Server seconds.
---@return JourneyBossAttemptsEvidence? evidence @Only for an encounter that ended inside a dungeon or raid.
function owner.Observe(state, scopeId, event, encounterId, difficultyId, success, endedAt)
    local map, clock = Instance(), Clock()
    local eligible = state and type(scopeId) == "string" and map and Integer(encounterId) and encounterId > 0
        and Integer(difficultyId)
    if event == "ENCOUNTER_START" then
        pull = eligible and clock and { encounterId = encounterId, difficultyId = difficultyId,
            instanceMapId = map, startedAt = clock } or nil
        return nil
    end

    local started = pull
    pull = nil
    if event ~= "ENCOUNTER_END" or not eligible or not Integer(endedAt) or not Known(success)
        or (success ~= 0 and success ~= 1) then return nil end

    ---@type JourneyBossAttemptsEvidence
    local evidence = { instanceMapId = map, difficultyId = difficultyId, endedAtServerSeconds = endedAt }
    local durationMs ---@type number?
    if started and started.encounterId == encounterId and started.difficultyId == difficultyId
        and started.instanceMapId == map and clock and clock >= started.startedAt then
        durationMs = floor((clock - started.startedAt) * 1000 + 0.5)
        evidence.durationMs = durationMs
    end

    if not state.bossAttempts or state.bossAttempts.scopeId ~= scopeId then
        state.bossAttempts = { scopeId = scopeId, failures = {} }
    end
    local failures = state.bossAttempts.failures
    for key, times in pairs(failures) do
        if times[#times] > endedAt or endedAt - times[#times] > IDLE_SECONDS then failures[key] = nil end
    end
    local key = format("%d:%d:%d", map, encounterId, difficultyId)
    if success == 0 and durationMs and durationMs > MIN_FAILURE_MS then
        local times = failures[key]
        if not times then
            local count = 0
            for _ in pairs(failures) do count = count + 1 end
            if count >= MAX_KEYS then return evidence end
            times = {}
            failures[key] = times
        end
        if times[#times] ~= endedAt then
            if #times == MAX_TIMES then table.remove(times, 1) end
            times[#times + 1] = endedAt
        end
    elseif success == 1 then
        for index, at in ipairs(failures[key] or {}) do evidence["failedAt" .. index] = at end
        failures[key] = nil
    end
    return evidence
end
