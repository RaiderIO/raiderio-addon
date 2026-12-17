-- dependencies: validate, db_client_journey_catalog

local ns = select(2, ...) ---@class ns @The addon namespace.

---@alias JourneyMemoryPolicyValue string|number|boolean|table<any, any> @What a policy may hold. A table holds more of the same; its keys are untrusted too.
---@alias JourneyMemoryPolicyValidator fun(value: any): boolean @Returns `true` when the untrusted value has the expected shape.

---@class JourneyMemoryPolicyRepetition
---@field public scope "episode"|"period"|"identity"|"character"
---@field public cooldownSeconds number

---@class JourneyMemoryPolicyCapture
---@field public preSeconds number
---@field public postSeconds number
---@field public confirmationTimeoutSeconds? number @Schema 2, close calls only.

---@class JourneyMemoryPolicySection @One kind of memory. Each kind adds its own fields; see `criteria` below.
---@field public repetition JourneyMemoryPolicyRepetition
---@field public capture JourneyMemoryPolicyCapture
---@field [string] JourneyMemoryPolicyValue

---@class JourneyMemoryPolicyCloseCall : JourneyMemoryPolicySection
---@field public maximumRemainingHealthPercent number
---@field public aliveSettleSeconds number
---@field public hostileDamageMaximumAgeSeconds number
---@field public maximumObservationGapSeconds? number @Schema 2.

---@class JourneyMemoryPolicyCriteria @The sections by name.
---@field public closeCall JourneyMemoryPolicyCloseCall
---@field [string] JourneyMemoryPolicySection

---@class JourneyMemoryPolicyRevision @What identifies a policy.
---@field public schemaVersion number @1, or 2 for a policy with the close call candidate fields.
---@field public policyVersion string @A positive integer as a string.
---@field public capability string

---@class JourneyMemoryPolicyDocument : JourneyMemoryPolicyRevision @The `memoryPolicy` of the catalog.
---@field public criteria JourneyMemoryPolicyCriteria

---@class JourneyMemoryPolicyApplied : JourneyMemoryPolicyDocument @The validated copy this file keeps.
---@field public catalogRevision number
---@field public episodeCriteria JourneyMemoryPolicyCriteria @A second copy, whose sections episodes share.

---@class JourneyMemoryPolicyStatus : JourneyMemoryPolicyRevision @The applied revision and what the other Journey modules support.
---@field public catalogRevision number
---@field public closeCallProtocol? number
---@field public encounterProtocol? number
---@field public canonicalInstanceProtocol? number
---@field public roamingThreatProtocol? number
---@field public clientBuild? number

---@class JourneyMemoryPolicyEpisode : JourneyMemoryPolicyRevision @The policy one episode works from.
---@field public catalogRevision number
---@field public criteria table<string, JourneyMemoryPolicySection> @The sections by name. Only the requested one is the episode's own copy.

-- Backend-owned resolved policy. This reader cannot observe catalog files written after addon load.
local MAX_NODES, MAX_DEPTH, MAX_ARRAY = 32768, 16, 4096
local MAX_CAPTURE_SECONDS, MAX_POLICY_SECONDS, MAX_POLICY_DAYS = 90, 2592000, 365
local CAPABILITY, CANDIDATE_CAPABILITY = "journey-memory-v1", "journey-memory-v2"
local MAX_CANDIDATE_LEASE_SECONDS = 3600
---@class JourneyMemoryPolicy
local owner = {}
ns.JourneyMemoryPolicy = owner

local Known = ns.validate.IsKnown
local GetNumber = ns.validate.GetNumber

---@param value any @Untrusted.
---@param minimum number
---@param maximum number
---@return boolean @`true` for a readable number within the bounds.
---@guard value is number
local function Number(value, minimum, maximum)
    return GetNumber(value, minimum, maximum) ~= nil
end

---@param value any @Untrusted.
---@param minimum number
---@param maximum number
---@return boolean @`true` for a readable whole number within the bounds.
---@guard value is number
local function Integer(value, minimum, maximum)
    return Number(value, minimum, maximum) and value == floor(value)
end

--- Copies a policy value in depth. Raises an error for anything a policy may not hold.
---@param value JourneyMemoryPolicyValue @Untrusted.
---@param seen table<table, true?> @The tables being copied, to refuse a cycle.
---@param depth number
---@param budget { count: number } @Counts the values copied so far.
---@return JourneyMemoryPolicyValue
local function Copy(value, seen, depth, budget)
    if not Known(value) then
        error("secret policy value")
    end
    budget.count = budget.count + 1
    if budget.count > MAX_NODES or depth > MAX_DEPTH then
        error("policy capacity exceeded")
    end
    if type(value) ~= "table" then
        if type(value) ~= "string" and type(value) ~= "number" and type(value) ~= "boolean" then
            error("unsupported policy value")
        end
        if type(value) == "number" and not Number(value, -9007199254740991, 9007199254740991) then
            error("invalid policy number")
        end
        if type(value) == "string" and #value > 256 then
            error("policy string too long")
        end
        return value
    end
    if seen[value] then
        error("cyclic policy")
    end
    seen[value] = true
    local result = {} ---@type table<string|number, JourneyMemoryPolicyValue>
    for key, child in pairs(value) do
        if not Known(key) or type(key) ~= "string" and not Integer(key, 1, MAX_ARRAY) then
            error("invalid policy key")
        end
        result[key] = Copy(child, seen, depth + 1, budget)
    end
    seen[value] = nil
    return result
end

--- Raises an error like `Copy`; callers that hold untrusted data use `pcall`.
---@generic T
---@param value T
---@return T
local function Clone(value)
    return Copy(value, {}, 0, { count = 0 })
end

---@param fields table<string, JourneyMemoryPolicyValidator> @The fields a table must have, and no others.
---@return JourneyMemoryPolicyValidator
local function Object(fields)
    ---@param value? JourneyMemoryPolicyValue
    return function(value)
        if type(value) ~= "table" then
            return false
        end
        for key in pairs(value) do
            if not fields[key] then
                return false
            end
        end
        for key, valid in pairs(fields) do
            if not valid(value[key]) then
                return false
            end
        end
        return true
    end
end

---@param valid JourneyMemoryPolicyValidator @Checks each item.
---@return JourneyMemoryPolicyValidator
local function Array(valid)
    ---@param value? JourneyMemoryPolicyValue
    return function(value)
        if type(value) ~= "table" or #value > MAX_ARRAY then
            return false
        end
        local count = 0
        for key, child in pairs(value) do
            if not Integer(key, 1, #value) or not valid(child) then
                return false
            end
            count = count + 1
        end
        return count == #value
    end
end

---@param ... string|number @The accepted values.
---@return JourneyMemoryPolicyValidator
local function Enum(...)
    local values = {} ---@type table<string|number, true>
    for _, value in ipairs({ ... }) do
        values[value] = true
    end
    return function(value)
        return values[value] == true
    end
end

-- The validators of single values. Each takes an untrusted value.

---@type JourneyMemoryPolicyValidator
local function Positive(value)
    return Integer(value, 1, 4294967295)
end

---@type JourneyMemoryPolicyValidator
local function Seconds(value)
    return Number(value, 0, MAX_POLICY_SECONDS)
end

---@type JourneyMemoryPolicyValidator
local function Percent(value)
    return Number(value, 0, 100)
end

---@type JourneyMemoryPolicyValidator
local function OptionalLevelLead(value)
    return value == nil or Integer(value, 1, 255)
end

---@type JourneyMemoryPolicyValidator
local function Identity(value)
    return type(value) == "string" and #value > 0 and #value <= 128 and value:match("^[a-zA-Z0-9][a-zA-Z0-9_.:%-]*$") ~= nil
end

local ids = Array(Positive)

---@type JourneyMemoryPolicyValidator
local function CaptureSeconds(value)
    return Number(value, 0, MAX_CAPTURE_SECONDS)
end

---@type JourneyMemoryPolicyValidator
local function PositiveSeconds(value)
    return Seconds(value) and value > 0
end

---@type JourneyMemoryPolicyValidator
local function Days(value)
    return Number(value, 0, MAX_POLICY_DAYS) and value > 0
end

---@type JourneyMemoryPolicyValidator
local function Copper(value)
    return Integer(value, 0, 9007199254740991)
end

---@type JourneyMemoryPolicyValidator
local function Count(value)
    return Integer(value, 1, MAX_ARRAY)
end

local capture = Object({ preSeconds = CaptureSeconds, postSeconds = CaptureSeconds })

--- A section: its repetition and capture, plus the fields of its kind.
---@param scope string @The only repetition scope the section accepts.
---@param fields? table<string, JourneyMemoryPolicyValidator>
---@return JourneyMemoryPolicyValidator
local function Presentation(scope, fields)
    fields = fields or {}
    fields.repetition = Object({ scope = Enum(scope), cooldownSeconds = Seconds })
    fields.capture = capture
    return Object(fields)
end

--- A curated identity: its name, IDs and aliases, plus the fields of its kind.
---@param fields? table<string, JourneyMemoryPolicyValidator>
---@return JourneyMemoryPolicyValidator
local function Curated(fields)
    fields = fields or {}
    fields.identity, fields.ids, fields.aliases = Identity, ids, ids
    return Object(fields)
end

--- A section repeated per identity, with its list of curated identities.
---@param fields? table<string, JourneyMemoryPolicyValidator> @The fields of each identity.
---@return JourneyMemoryPolicyValidator
local function WithIdentities(fields)
    return Presentation("identity", { identities = Array(Curated(fields)) })
end

---@type JourneyMemoryPolicyValidator
local function Fraction(value)
    return Number(value, 0, 1)
end

local criteria = Object({
    closeCall = Presentation("episode", { maximumRemainingHealthPercent = Percent, aliveSettleSeconds = PositiveSeconds, hostileDamageMaximumAgeSeconds = PositiveSeconds }),
    perseverance = Presentation("period", { minimumFailedAttempts = Count, minimumAttemptSeconds = PositiveSeconds, inactivityExpiryDays = Days }),
    clutchVictory = Presentation("episode", { maximumLivingRaidMembers = Count, maximumLivingRaidPercent = Percent, maximumLivingPartyMembers = Positive }),
    comeback = Presentation("episode", { sustainedRecoverySeconds = PositiveSeconds }),
    itemGift = Presentation("identity", { minimumUsableCapacityIncrease = Count, minimumIncomingItemQuantity = Count, usefulness = Enum("capacity-increase", "curated-item"), eligibleItemIds = ids }),
    currencyGift = Presentation("character", { minimumCopper = Copper, minimumPreTradeBalancePercent = Percent }),
    roamingThreat = Presentation("identity", { identities = Array(Curated()), minimumLevelLead = OptionalLevelLead }),
    bossReveal = WithIdentities({ signal = Enum("target", "dialogue", "scene"), signalIds = ids }),
    canonicalInstance = WithIdentities(),
    collectible = Presentation("identity", { minimumQuality = function(v) return Integer(v, 0, 7) end, identities = Array(Curated({ collection = Enum("mount", "companion"), itemIds = ids })) }),
    hunterTame = WithIdentities(),
    legendary = WithIdentities({ completionItemIds = ids, componentPresentation = Presentation("identity"), completionPresentation = Presentation("identity"), components = Array(Object({ identity = Identity, itemId = Positive, aliases = ids, quantity = Positive, ["repeat"] = Enum("first", "quantity") })) }),
    questSetPiece = WithIdentities({ signal = Enum("objective", "dialogue", "scene"), signalIds = ids }),
    transport = WithIdentities({ type = Enum("boat", "zeppelin", "tram"), minimumTravelSeconds = PositiveSeconds }),
    dangerousRoute = WithIdentities({ minimumLevel = Positive, maximumLevel = Positive, timeoutSeconds = PositiveSeconds, maximumCheckpointGapSeconds = PositiveSeconds, checkpoints = Array(Object({ uiMapId = Positive, xFraction = Fraction, yFraction = Fraction, radiusFraction = Fraction })) }),
    fatalFall = Presentation("character", { firstPresentation = Enum("spotlight", "memorial") }),
    battlegroundObjective = Presentation("identity", { decisivePresentation = Presentation("episode"), identities = Array(Curated({ captureStatIds = ids, returnStatIds = ids, decisiveObjectiveIds = ids, decisiveWindowSeconds = PositiveSeconds })) }),
    nemesis = Presentation("period", { consecutiveDeaths = Count, formationWindowSeconds = PositiveSeconds, activePeriodDays = Days }),
})

---@type JourneyMemoryPolicyValidator
local function Revision(value)
    return type(value) == "string" and #value <= 16 and value:match("^[1-9]%d*$") ~= nil
end

local validate = Object({ schemaVersion = Enum(1), policyVersion = Revision, capability = Enum(CAPABILITY), criteria = criteria })

---@param seconds any @Untrusted.
---@return number? milliseconds @Nothing unless the seconds are a whole number of milliseconds within the policy bounds.
local function Milliseconds(seconds)
    if not Number(seconds, 0, MAX_POLICY_SECONDS) then
        return nil
    end
    local result = floor(seconds * 1000 + 0.5)
    if result / 1000 ~= seconds then
        return nil
    end
    return result
end

-- Reuse schema one's strict shape after removing only the required schema-two additions.
---@param value JourneyMemoryPolicyDocument @Untrusted.
---@return boolean
local function ValidateCandidate(value)
    if type(value) ~= "table" or value.schemaVersion ~= 2 or value.capability ~= CANDIDATE_CAPABILITY
        or type(value.criteria) ~= "table" or type(value.criteria.closeCall) ~= "table"
        or type(value.criteria.closeCall.capture) ~= "table" then
        return false
    end
    local closeCall = value.criteria.closeCall
    local timeout = closeCall.capture.confirmationTimeoutSeconds
    local gap = closeCall.maximumObservationGapSeconds
    if not Number(timeout, 0, MAX_CANDIDATE_LEASE_SECONDS) or timeout <= 0 then
        return false
    end
    local legacyShape = Clone(value)
    legacyShape.schemaVersion, legacyShape.capability = 1, CAPABILITY
    legacyShape.criteria.closeCall.capture.confirmationTimeoutSeconds = nil
    legacyShape.criteria.closeCall.maximumObservationGapSeconds = nil
    if not validate(legacyShape) then
        return false
    end
    local preMs, postMs, timeoutMs = Milliseconds(closeCall.capture.preSeconds), Milliseconds(closeCall.capture.postSeconds), Milliseconds(timeout)
    local settleMs = Milliseconds(closeCall.aliveSettleSeconds)
    local gapMs = Milliseconds(gap)
    local hostileMs = Milliseconds(closeCall.hostileDamageMaximumAgeSeconds)
    local cooldownMs = Milliseconds(closeCall.repetition.cooldownSeconds)
    return preMs ~= nil and postMs ~= nil and timeoutMs ~= nil and settleMs ~= nil
        and hostileMs ~= nil and cooldownMs ~= nil and gapMs ~= nil and gapMs > 0
        and gapMs <= settleMs and preMs + postMs > 0
        and timeoutMs > postMs + settleMs
end

---@param value JourneyMemoryPolicyDocument @Untrusted.
---@return boolean
local function Validate(value)
    return validate(value) or ValidateCandidate(value)
end

local applied, issue ---@type JourneyMemoryPolicyApplied?, string?
local catalog = ns.CLIENT_JOURNEY_CATALOG
if type(catalog) == "table" and catalog.memoryPolicy ~= nil then
    local ok, copy = pcall(Clone, catalog.memoryPolicy)
    if ok and Validate(copy) and Positive(catalog.revision) then
        -- The validated copy becomes the applied policy once the two fields below are added.
        applied = copy --[[@as JourneyMemoryPolicyApplied]]
        applied.catalogRevision = catalog.revision
        applied.episodeCriteria = Clone(applied.criteria)
    else
        issue = "Invalid Journey memory policy; memory collection disabled"
    end
end

---@return JourneyMemoryPolicyStatus? revision @Nothing when no policy applies.
function owner.GetAppliedRevision()
    return applied and { schemaVersion = applied.schemaVersion, policyVersion = applied.policyVersion, capability = applied.capability, catalogRevision = applied.catalogRevision } or nil
end

--- The applied revision, with the protocols the other Journey modules report.
---@return JourneyMemoryPolicyStatus? status @Nothing when no policy applies.
---@return string? issue @Why the catalog's policy was refused.
function owner.GetStatus()
    local status = owner.GetAppliedRevision()
    local episodes = ns.JourneyCloseCallEpisodes
    if status and status.schemaVersion == 2 and episodes then
        local protocol = episodes.GetProtocol()
        if protocol == 1 or protocol == 2 then status.closeCallProtocol = protocol end
    end
    local encounterAdapter = ns.JourneyEncounterAdapter
    if status and status.schemaVersion == 2 and encounterAdapter then
        local protocol = encounterAdapter.GetProtocol()
        if protocol == 1 or protocol == 2 then status.encounterProtocol = protocol end
    end
    local journal = ns.JourneyJournal
    if status and journal then
        if journal.CanonicalInstanceProtocol() == 1 then status.canonicalInstanceProtocol = 1 end
    end
    local roaming = ns.JourneyRoamingThreat
    if status and status.schemaVersion == 2 and roaming then
        if roaming.GetProtocol() == 1 then
            -- The actual build is read below independently of the version string.
            local built, _, number = pcall(GetBuildInfo) ---@type boolean, string, string|number|nil
            if built and Known(number) then
                if type(number) == "string" and number:match("^[1-9]%d*$") then number = tonumber(number) end
                if Integer(number, 1, 0xffffffff) then status.roamingThreatProtocol, status.clientBuild = 1, number end
            end
        end
    end
    return status, issue
end

-- The journal calls this only after its ordinary consent/catalog/identity admission.
---@param section string @The name of a section in the policy criteria.
---@param admitted boolean
---@return JourneyMemoryPolicyEpisode? episode
---@return string? issue @Why there is no episode.
function owner.BeginEpisode(section, admitted)
    if admitted ~= true or not applied or not applied.criteria[section] then
        return nil, issue or "Journey memory policy unavailable"
    end
    -- Only the requested section is private to the episode. Sharing the other sections keeps starting an
    -- episode from cloning the whole policy, which takes milliseconds and can happen several times a second.
    local criteria = {} ---@type table<string, JourneyMemoryPolicySection>
    for name, value in pairs(applied.episodeCriteria) do
        criteria[name] = value
    end
    criteria[section] = Clone(applied.criteria[section])
    return { schemaVersion = applied.schemaVersion, capability = applied.capability, policyVersion = applied.policyVersion, catalogRevision = applied.catalogRevision, criteria = criteria }
end
