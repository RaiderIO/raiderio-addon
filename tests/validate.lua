-- Run from the addon root with Lua 5.1 (e.g. lua tests/validate.lua).
-- Pins what the shared validators in modules/core/validate.lua accept, refuse and return.

-- The game offers these as globals.
floor = math.floor

-- A secret value: reading it is allowed, comparing or computing with it raises an error, as in the game.
local function Refuse()
    error("secret value used", 0)
end
local SECRET = setmetatable({}, {
    __eq = Refuse, __lt = Refuse, __le = Refuse, __add = Refuse, __sub = Refuse, __mul = Refuse, __div = Refuse,
    __mod = Refuse, __unm = Refuse, __concat = Refuse, __len = Refuse, __index = Refuse, __call = Refuse,
})

local ns = { coreutil = { issecretvalue = function(value) return rawequal(value, SECRET) end } }
assert(loadfile("modules/core/validate.lua"))("RaiderIO", ns)
local validate = ns.validate

local NAN, HUGE = 0 / 0, math.huge
local MAX_SAFE = 2 ^ 53 - 1

---@param ... any
---@return string @The number of values and each of them, so that trailing nils count.
local function List(...)
    local count, parts = select("#", ...), {}
    for index = 1, count do
        local value = select(index, ...)
        parts[index] = rawequal(value, SECRET) and "<secret>" or tostring(value)
    end
    return count .. ":" .. table.concat(parts, ",")
end

---@param label string
---@param expected string
---@param ... any
local function Expect(label, expected, ...)
    local actual = List(...)
    assert(actual == expected, label .. ": expected " .. expected .. ", got " .. actual)
end

-- IsKnown: everything but a secret.
for _, value in ipairs({ true, false, 0, NAN, "", {}, print }) do
    assert(validate.IsKnown(value) == true, "IsKnown accepts " .. tostring(value))
end
assert(validate.IsKnown(nil) == true, "IsKnown accepts nil")
assert(validate.IsKnown(SECRET) == false, "IsKnown refuses a secret")

-- GetInteger: the value itself for a whole number within the bounds, otherwise nothing. Infinity counts as
-- whole, so it passes when a bound is infinite; callers bound it with a finite number.
for _, case in ipairs({
    { 0, 0, 10 }, { 10, 0, 10 }, { 5, 5, 5 }, { -3, -5, 5 }, { MAX_SAFE, 0, MAX_SAFE }, { 2 ^ 53, 0, HUGE },
    { 4294967295, 0, 4294967295 }, { HUGE, 0, HUGE }, { -HUGE, -HUGE, 0 },
}) do
    assert(validate.GetInteger(case[1], case[2], case[3]) == case[1], "GetInteger accepts " .. case[1])
end
for label, case in pairs({
    ["below"] = { -1, 0, 10 }, ["above"] = { 11, 0, 10 }, ["fraction"] = { 1.5, 0, 10 }, ["NaN"] = { NAN, 0, 10 },
    ["infinity above the bound"] = { HUGE, 0, MAX_SAFE }, ["infinity below the bound"] = { -HUGE, -MAX_SAFE, 0 },
    ["string"] = { "1", 0, 10 },
    ["boolean"] = { true, 0, 10 }, ["table"] = { {}, 0, 10 }, ["secret"] = { SECRET, 0, 10 },
    ["above the safe range"] = { 2 ^ 53, 0, MAX_SAFE },
}) do
    Expect("GetInteger refuses " .. label, "0:", validate.GetInteger(case[1], case[2], case[3]))
end
Expect("GetInteger refuses nil", "0:", validate.GetInteger(nil, 0, 10))

-- GetNumber: like GetInteger, but fractions pass. NaN never does; infinity only when a bound allows it.
for _, case in ipairs({
    { 0, 0, 10 }, { 10, 0, 10 }, { 1.5, 0, 10 }, { -0.25, -1, 1 }, { 1e308, 0, HUGE }, { HUGE, 0, HUGE },
    { -HUGE, -HUGE, 0 },
}) do
    assert(validate.GetNumber(case[1], case[2], case[3]) == case[1], "GetNumber accepts " .. case[1])
end
for label, case in pairs({
    ["below"] = { -0.5, 0, 10 }, ["above"] = { 10.5, 0, 10 }, ["NaN"] = { NAN, -HUGE, HUGE },
    ["infinity above the bound"] = { HUGE, 0, MAX_SAFE }, ["string"] = { "1", 0, 10 }, ["boolean"] = { false, 0, 10 },
    ["table"] = { {}, 0, 10 }, ["secret"] = { SECRET, 0, 10 },
}) do
    Expect("GetNumber refuses " .. label, "0:", validate.GetNumber(case[1], case[2], case[3]))
end
Expect("GetNumber refuses nil", "0:", validate.GetNumber(nil, 0, 10))

-- IsTrue: only the boolean `true`.
assert(validate.IsTrue(true) == true, "IsTrue accepts true")
for _, value in ipairs({ false, 1, "true", {} }) do
    assert(validate.IsTrue(value) == false, "IsTrue refuses " .. tostring(value))
end
assert(validate.IsTrue(nil) == false, "IsTrue refuses nil")
assert(validate.IsTrue(SECRET) == false, "IsTrue refuses a secret")

local function Echo(...)
    return ...
end
local function Raise()
    error("boom")
end

-- Read and ReadKnown: nothing for a missing function or a raised error; otherwise every result, nils included.
for name, read in pairs({ Read = validate.Read, ReadKnown = validate.ReadKnown }) do
    Expect(name .. " without a function", "0:", read(nil))
    Expect(name .. " with a number", "0:", read(1, 2))
    Expect(name .. " with a table", "0:", read({}))
    Expect(name .. " with a secret", "0:", read(SECRET))
    Expect(name .. " when the function raises", "0:", read(Raise, 1))
    Expect(name .. " when the function returns nothing", "0:", read(Echo))
    Expect(name .. " passes arguments and keeps nils", "4:1,nil,x,nil", read(Echo, 1, nil, "x", nil))
    Expect(name .. " keeps false", "2:false,0", read(Echo, false, 0))
end

-- Read hands secrets on; ReadKnown returns nothing when any result is one.
Expect("Read keeps a secret result", "3:1,<secret>,2", validate.Read(Echo, 1, SECRET, 2))
Expect("ReadKnown drops everything for a secret first result", "0:", validate.ReadKnown(Echo, SECRET, 1))
Expect("ReadKnown drops everything for a secret later result", "0:", validate.ReadKnown(Echo, 1, 2, SECRET))
Expect("ReadKnown drops everything for a secret after a nil", "0:", validate.ReadKnown(Echo, nil, nil, SECRET))
Expect("ReadKnown keeps results without a secret", "3:1,nil,2", validate.ReadKnown(Echo, 1, nil, 2))

print("validate: ok")
