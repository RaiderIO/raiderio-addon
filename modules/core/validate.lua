-- dependencies: coreutil

local ns = select(2, ...) ---@class ns @The addon namespace.
local issecretvalue = ns.coreutil.issecretvalue

-- Checks for values the addon cannot trust: results of game APIs, which may be secret or missing on a client,
-- and saved variables or server config, which may hold anything.
---@class ValidateNS
local validate = {}
ns.validate = validate

-- Returns `true` when the value is not a secret.
---@param value any
---@return boolean
function validate.IsKnown(value)
    return not issecretvalue(value)
end

-- Return the `value` if it's a number within range and it's not a secret.
---@param value any
---@param minimum number
---@param maximum number
---@return integer? value
function validate.GetInteger(value, minimum, maximum)
    if issecretvalue(value) or type(value) ~= "number" or value < minimum or value > maximum or value ~= floor(value) then
        return
    end
    return value
end

-- Return the `value` if it's a number within range and it's not a secret.
---@param value any
---@param minimum number
---@param maximum number
---@return number? value
function validate.GetNumber(value, minimum, maximum)
    if issecretvalue(value) or type(value) ~= "number" or value ~= value or value < minimum or value > maximum then
        return
    end
    return value
end

-- Check that `value` is `true` and not a secret.
---@param value boolean
---@return boolean
function validate.IsTrue(value)
    return not issecretvalue(value) and value == true
end

-- If the `ok` is true, returns the arguments, otherwise returns `nil`.
---@param ok boolean
---@param ... any
---@return any ...
local function ResultsOnSuccess(ok, ...)
    if ok then
        return ...
    end
end

-- If any arguments are a secret value, returns `nil`, otherwise the input arguments are returned as-is.
---@param ok boolean
---@param ... any
---@return any ...
local function KnownResultsOnSuccess(ok, ...)
    if not ok then
        return
    end
    for index = 1, select("#", ...) do
        if issecretvalue(select(index, ...)) then
            return
        end
    end
    return ...
end

-- Calls a game API that may be missing on this client or raise an error. Secret results are returned as they are.
---@generic A, B, C, D, E, F, G, H, I, J, K, L, M, N
---@param fn? fun(...): A?, B?, C?, D?, E?, F?, G?, H?, I?, J?, K?, L?, M?, N? @A game API with up to 14-results.
---@param ... any @Passed to `fn`.
---@return A?, B?, C?, D?, E?, F?, G?, H?, I?, J?, K?, L?, M?, N? @Everything `fn` returned, or `nil` when it is missing or errored.
function validate.Read(fn, ...)
    if type(fn) ~= "function" then
        return
    end
    return ResultsOnSuccess(pcall(fn, ...))
end

-- Like `validate.Read`, but returns nothing when any of the results is a secret.
---@generic A, B, C, D, E, F, G, H, I, J, K, L, M, N
---@param fn? fun(...): A?, B?, C?, D?, E?, F?, G?, H?, I?, J?, K?, L?, M?, N? @A game API; fourteen results, the most a caller reads. Anything but a function counts as missing.
---@param ... any @Passed to `fn`.
---@return A?, B?, C?, D?, E?, F?, G?, H?, I?, J?, K?, L?, M?, N? @Everything `fn` returned, or nothing when it is missing, raised an error or returned a secret.
function validate.ReadKnown(fn, ...)
    if type(fn) ~= "function" then
        return
    end
    return KnownResultsOnSuccess(pcall(fn, ...))
end
