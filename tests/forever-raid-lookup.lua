-- Run from the addon root with lua5.1 tests/forever-raid-lookup.lua.
-- Packs a Forever raiding record the way Raider.IO's generateRaidingAddonData does, then checks the provider finds the
-- character's surname bucket in its ruleset's database and unpacks each partition as its own raid.
local function read(path)
    local file = assert(io.open(path))
    local source = file:read("*a")
    file:close()
    return source
end
local function section(source, first, last)
    local start = assert(source:find(first, 1, true), first)
    return source:sub(start, assert(source:find(last, start + #first, true), last) - 1)
end
local providerSource = read("modules/core/provider.lua")
local chunk = table.concat({
    "local ns, util, IS_FOREVER = ...",
    "local band, rshift, lshift = bit.band, bit.rshift, bit.lshift",
    section(providerSource, "local function BinarySearchGetIndexFromName", "local ENCODER_MYTHICPLUS_FIELDS"),
    section(providerSource, "local ENCODER_RAIDING_FIELDS", "local ORDERED_ROLES"),
    section(providerSource, "local function SortRaidProgress(a, b)", "---@class DataProviderRecruitmentProfile"),
    "return SearchForBucketByName, UnpackRaidData",
}, "\n")

local function compare(a, b)
    a, b = a:lower(), b:lower()
    return a == b and 0 or (a < b and -1 or 1)
end
local env = setmetatable({
    format = string.format,
    floor = math.floor,
    ceil = math.ceil,
    strbyte = string.byte,
    min = math.min,
    max = math.max,
    strcmputf8i = compare,
    bit = {
        band = function(a, b)
            local result, bitValue = 0, 1
            while a > 0 and b > 0 do
                if a % 2 == 1 and b % 2 == 1 then
                    result = result + bitValue
                end
                a, b, bitValue = math.floor(a / 2), math.floor(b / 2), bitValue * 2
            end
            return result
        end,
        rshift = function(a, n) return math.floor(a / 2 ^ n) end,
        lshift = function(a, n) return a * 2 ^ n end,
    },
}, { __index = _G })
local function load51(text)
    if setfenv then
        return setfenv(assert(loadstring(text)), env)
    end
    return assert(load(text, "provider", "t", env))
end

---@param fields number[] @Pairs of value and bit width, least significant bit first like packFieldsToByteArray.
local function pack(fields, byteSize)
    local bits = {}
    for i = 1, #fields, 2 do
        local value = fields[i]
        for _ = 1, fields[i + 1] do
            bits[#bits + 1] = value % 2
            value = math.floor(value / 2)
        end
    end
    local bytes = {}
    for i = 1, byteSize do
        local byte = 0
        for j = 8, 1, -1 do
            byte = byte * 2 + (bits[(i - 1) * 8 + j] or 0)
        end
        bytes[i] = string.char(byte)
    end
    return table.concat(bytes)
end

local RECORD_SIZE = 4
local raids = {
    { id = 249, mapId = 249, name = "Onyxia's Lair", shortName = "ONY", bossCount = 1, ordinal = 1 },
    { id = 3052, mapId = 3052, name = "The Barrow Deeps", shortName = "BD", bossCount = 9, ordinal = 2 },
    { id = 2981, mapId = 2981, name = "Hyjal Summit", shortName = "HS", bossCount = 13, ordinal = 3 },
}

---@param kills table<number, number[]> @1 per killed boss by raid index, normal difficulty.
---@param mainProgress table<number, number> @The main's bosses killed by raid index.
local function record(kills, mainProgress)
    local fields = {}
    local function push(value, width)
        fields[#fields + 1] = value
        fields[#fields + 1] = width
    end
    for raidIndex, raid in ipairs(raids) do
        for boss = 1, raid.bossCount do
            push(kills[raidIndex] and kills[raidIndex][boss] or 0, 1)
        end
    end
    local countBits = { 1, 4, 4 } -- what counts to 1, 9 and 13 bosses need
    for raidIndex = 1, #raids do
        push(mainProgress[raidIndex] or 0, countBits[raidIndex])
    end
    return pack(fields, RECORD_SIZE)
end

local provider = {
    data = 2,
    region = "us",
    ruleset = "pvp",
    recordSizeInBytes = RECORD_SIZE,
    surnamePrefixLength = 2,
    encodingOrder = { 1, 3, 4 },
    currentRaids = raids,
    previousRaids = {},
    db = {
        ["Br"] = { 0, "Aria Brightwood", "Slayer Broxson" },
        [""] = { RECORD_SIZE * 2, "Solo" },
        ["Ór"] = { RECORD_SIZE * 3, "Élan Órla" },
        ["br"] = { RECORD_SIZE * 4, "Zed brook" },
    },
    lookup = {
        record({ { 1 } }, {})
            .. record({ { 1 }, { 1, 1, 1, 0, 0, 0, 0, 0, 1 } }, { [3] = 13 })
            .. record({ [3] = { 1 } }, {})
            .. record({ [2] = { 1 } }, {})
            .. record({ { 1 }, { 1 } }, { 1, 9, 2 }),
    },
}

local ns = { PROVIDER_DATA_TYPE = { MythicKeystone = 1, Raid = 2, Recruitment = 3, PvP = 4 } }
-- the addon's own reading of a ruleset from text, with the player's ruleset stubbed
local util = load51("local util = {}\n" .. section(read("modules/core/util.lua"), "---@type table<string, \"hardcore\"", "---- The ruleset a Forever character plays on") .. "\nreturn util")()
local SearchForBucketByName, UnpackRaidData = load51(chunk)(ns, util, true)

---@param realm? string @A unit's internal realm or a searched ruleset; neither picks the bucket.
local function profile(name, realm)
    local bucket, baseOffset = SearchForBucketByName(provider, provider.lookup, provider.db, name, realm or "CAMWOWUS2Realm10RPPvP")
    return bucket and UnpackRaidData(bucket, baseOffset, provider)
end
local function summary(raidProfile)
    local parts = {}
    for _, raidProgress in ipairs(raidProfile.raidProgress) do
        local group = raidProgress.progress[1]
        parts[#parts + 1] = string.format("%s%s %d/%d", raidProgress.isMainProgress and "main " or "", raidProgress.raid.shortName, group.kills, raidProgress.raid.bossCount)
    end
    return table.concat(parts, ", ")
end

local slayer = assert(profile("Slayer Broxson"), "surname bucket lookup")
assert(summary(slayer) == "ONY 1/1, BD 4/9, main HS 13/13", summary(slayer))
assert(slayer.progress[1].raid == raids[1])
assert(table.concat(slayer.progress[2].killsPerBoss) == "111000001", "one bit per boss, in boss order")

local aria = assert(profile("Aria Brightwood"))
assert(summary(aria) == "ONY 1/1", summary(aria))

assert(summary(assert(profile("Solo"), "bare bucket")) == "HS 1/13")
assert(slayer.ruleset == "pvp", "a profile carries the ruleset of the database it came from")
assert(not profile("Slayer Unknown"))
assert(profile("slayer broxson"), "a typed name finds its bucket in any case")
assert(summary(assert(profile("Zed brook"), "a bucket that differs from another only in case")) == "ONY 1/1, main ONY 1/1, BD 1/9, main BD 9/9, main HS 2/13", "own progress before the main's, raid by raid")
assert(profile("ARIA BRIGHTWOOD"), "no bucket in the typed case")

assert(util:GetForeverRulesetSlugFromText("US-PVP") == "pvp" and util:GetForeverRulesetSlugFromText("PvP RP") == "pvp-rp")
assert(util:GetForeverRulesetSlugFromText("rp-pvp") == "pvp-rp", "rp is not a region prefix")
assert(not util:GetForeverRulesetSlugFromText("CAMWOWUS2Realm10RPPvP"), "an internal realm names no ruleset")

assert(summary(assert(profile("Élan Órla"), "multi-byte surname prefix")) == "BD 1/9")
assert(profile("Slayer Broxson", "pvp-rp"), "a name is unique in its region, so a searched ruleset does not hide it")

print("forever-raid-lookup: ok")
