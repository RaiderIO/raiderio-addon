-- dependencies: safety, coreutil, validate

local ns = select(2, ...) ---@class ns @The addon namespace.

local issecretvalue = ns.coreutil.issecretvalue
local GetInteger = ns.validate.GetInteger
local IsTrue = ns.validate.IsTrue
local C_Timer = ns.Safety.Timers("beacon")
local RegionalUniqueNamesEnabled = ns.coreutil.RegionalUniqueNamesEnabled
local IsHardcoreActive = C_GameRules.IsHardcoreActive ---@type fun(): boolean
local UNKNOWNOBJECT = ns.coreutil.GetGlobal("string", "UNKNOWNOBJECT")
local WHO_LIST_FORMAT = ns.coreutil.GetGlobal("string", "WHO_LIST_FORMAT")
local WHO_LIST_GUILD_FORMAT = ns.coreutil.GetGlobal("string", "WHO_LIST_GUILD_FORMAT")

local SCHEMA_VERSION = 2
local WHO_SCHEMA_VERSION = 3
local MESSAGE_KIND = 3
local GUILD_PROTOCOL_VERSION = 1
local MAX_BODY_BYTES = 8192
local MAX_ITEM_BYTES = 1024
local MAX_CACHE = 512
local MAX_PENDING = 32
local MAX_WHO_PENDING = 128
local WHO_SENDS_PER_TICK = 4
local MAX_CLASS_ID = 64
local LAST_EQUIPMENT_SLOT = 19
local REFRESH_SECONDS = 900
local INSPECT_RETRY_SECONDS = 60
local TICK_SECONDS = 0.5
local SCAN_SECONDS = 1
local INSPECT_SECONDS = 3
local GEAR_SECONDS = 2
local MAX_INTEGER = 2147483647
local MAX_TIMESTAMP = 4294967295
local MAX_BUILD = 10000000

local GENDERS = { [2] = 1, [3] = 2 } ---@type table<number, number> `UnitSex` to the payload gender.
local FACTIONS = { Alliance = 1, Horde = 2 } ---@type table<string, number> `UnitFactionGroup` to the payload faction.

local SCAN_UNITS = { "player", "target", "mouseover" } ---@type UnitToken[]
do
    for i = 1, 4 do
        SCAN_UNITS[#SCAN_UNITS + 1] = format("party%d", i)
    end
    for i = 1, 40 do
        SCAN_UNITS[#SCAN_UNITS + 1] = format("raid%d", i)
    end
    for i = 1, 40 do
        SCAN_UNITS[#SCAN_UNITS + 1] = format("nameplate%d", i)
    end
end

---@class CharacterObservationsOptions
---@field public Callback CallbackModule
---@field public GuildProtocol? fun(): number? @The guild payload version the desktop accepts.
---@field public IsArmed fun(): boolean @Whether the beacon wants observations right now.
---@field public IsInspectBusy fun(): boolean @Whether the beacon owns the shared inspection.
---@field public ReadTalents fun(token: UnitToken): ClientBeaconCombatantTalents? @Only `kind` `0` (traits) is read, as `{ nodeId, entryId, rank }` entries.
---@field public Encode fun(data: table): string?
---@field public Queue fun(kind: number, body: string, key: string): boolean @Returns `true` if the stream accepted the body.
---@field public CancelQueued fun()

---@class CharacterObservationHomeRealm
---@field public guidRealmId number
---@field public regionId number
---@field public name? string @Only set together with `normalizedName`, Forever can hide realm names.
---@field public normalizedName? string
---@field public hardcore? boolean

---@class CharacterObservationEquipment
---@field public observedAt number
---@field public complete boolean
---@field public items { [1]: number, [2]: string }[] @`{ slot, itemString }`

---@class CharacterObservationTalents
---@field public observedAt number
---@field public complete boolean
---@field public kind "traits"
---@field public entries number[][]

---@class CharacterObservation
---@field public schemaVersion number
---@field public build number
---@field public observedAt number
---@field public source "self"|"observed"
---@field public guid string
---@field public name string
---@field public surname? string @Forever's second name.
---@field public realmName? string
---@field public classId number
---@field public raceId number
---@field public level number
---@field public gender number
---@field public faction number
---@field public homeRealm CharacterObservationHomeRealm
---@field public guildName? string
---@field public guildSameRuleset? boolean
---@field public equipment? CharacterObservationEquipment
---@field public talents? CharacterObservationTalents

---@class CharacterWhoObservation
---@field public schemaVersion number
---@field public source "who"
---@field public guildName? string
---@field public build number
---@field public observedAt number
---@field public regionId number
---@field public name string
---@field public surname? string
---@field public classId number
---@field public level number

--- Matches JavaScript's UTF-16 length bounds while rejecting malformed UTF-8 without cutting a name.
---@param value any
---@param maximum number @The maximum length in UTF-16 code units.
---@return string?
local function GetText(value, maximum)
    if issecretvalue(value) or type(value) ~= "string" or value == "" or value:find("[%z\1-\31\127|]") then
        return
    end
    local index, units = 1, 0
    while index <= #value do
        local first = value:byte(index)
        local length = first < 128 and 1
            or first >= 194 and first <= 223 and 2
            or first >= 224 and first <= 239 and 3
            or first >= 240 and first <= 244 and 4
        if not length or index + length - 1 > #value then
            return
        end
        for offset = 1, length - 1 do
            local byte = value:byte(index + offset)
            if byte < 128 or byte > 191 then
                return
            end
        end
        local second = value:byte(index + 1)
        if (first == 224 and second < 160)
            or (first == 237 and second >= 160)
            or (first == 240 and second < 144)
            or (first == 244 and second >= 144) then
            return
        end
        units, index = units + (length == 4 and 2 or 1), index + length
    end
    return units <= maximum and value or nil
end

---@param guid any
---@return number? realmId
local function GetGUIDRealmID(guid)
    if not GetText(guid, 64) then
        return
    end
    local realm, player = guid:match("^Player%-([1-9]%d*)%-(%x+)$") ---@type string?, string?
    if not realm or not player or #realm > 10 or #player > 8 or not GetInteger(tonumber(player, 16), 1, MAX_TIMESTAMP) then
        return
    end
    local realmId = tonumber(realm)
    return realmId and GetInteger(realmId, 1, MAX_INTEGER)
end

---@param token UnitToken
---@param guid string
---@return boolean
local function IsUnitGUID(token, guid)
    local current = UnitGUID(token)
    return not issecretvalue(current) and current == guid
end

---@return number?
local function GetBuild()
    local _, buildText = GetBuildInfo()
    local build = tonumber(buildText)
    return build and GetInteger(build, 1, MAX_BUILD)
end

---@return number?
local function GetObservedAt()
    return GetInteger(GetServerTime(), 1, MAX_TIMESTAMP)
end

---@return CharacterObservationHomeRealm? home, string? playerGUID
local function GetHomeRealm()
    local guid = UnitGUID("player")
    local guidRealmId = GetGUIDRealmID(guid)
    local regionId = GetInteger(GetCurrentRegion(), 1, 5)
    if not guidRealmId or not regionId then
        return
    end
    ---@type CharacterObservationHomeRealm
    local home = { guidRealmId = guidRealmId, regionId = regionId }
    local name, normalizedName = GetText(GetRealmName(), 64), GetText(GetNormalizedRealmName(), 64)
    if name and normalizedName then
        home.name, home.normalizedName = name, normalizedName
    end
    local hardcore = IsHardcoreActive()
    if not issecretvalue(hardcore) then
        home.hardcore = hardcore
    end
    return home, guid
end

---@param link any
---@return string? itemString @The `item:...` payload, if the link is a valid item link.
local function GetItemString(link)
    local payload = not issecretvalue(link) and type(link) == "string" and link:match("|H(item:[^|]*)|h")
    if not payload or #payload > MAX_ITEM_BYTES then
        return
    end
    local id, fields = payload:match("^item:([1-9]%d*)(.*)$") ---@type string?, string
    if not id then
        return
    end
    if fields ~= "" then
        if fields:sub(1, 1) ~= ":" then
            return
        end
        for field in (fields:sub(2) .. ":"):gmatch("([^:]*):") do ---@type string
            if field ~= "" and not field:match("^%-?%d+$") then
                return
            end
        end
    end
    return payload
end

--- Invalid or oversized item strings reject the whole section. Nothing is partially forwarded or truncated.
---@param token UnitToken
---@param observedAt number
---@return CharacterObservationEquipment?
local function GetEquipment(token, observedAt)
    local items = {} ---@type { [1]: number, [2]: string }[]
    local complete = token == "player"
    for slot = 1, LAST_EQUIPMENT_SLOT do
        local link = GetInventoryItemLink(token, slot)
        if issecretvalue(link) then
            complete = false
        elseif link then
            local payload = GetItemString(link)
            if not payload then
                return
            end
            items[#items + 1] = { slot, payload }
        elseif complete then
            local itemId = GetInventoryItemID(token, slot)
            if issecretvalue(itemId) or (itemId and itemId ~= 0) then
                complete = false
            end
        end
    end
    if complete or items[1] then
        return { observedAt = observedAt, complete = complete, items = items }
    end
end

---@param options CharacterObservationsOptions
---@return boolean @Whether the desktop accepts guild fields in the payload.
local function IsGuildProtocolSupported(options)
    return options.GuildProtocol ~= nil and options.GuildProtocol() == GUILD_PROTOCOL_VERSION
end

---@param name string
---@return boolean
local function IsSingleWord(name)
    return not name:find("[%s:%-]")
end

---@class CharacterObservations
---@field public Observe fun(token: UnitToken)
---@field public ObserveWhoResults fun()
---@field public Preempt fun() @Drops the outstanding background inspection.
---@field public OnInspectReady fun(guid: string)
---@field public Stop fun()
---@field public Update fun() @Starts or stops collecting depending on `options.IsArmed()`.

--- Collects character sightings for the beacon. The beacon supplies its shared inspection lock and stream queue.
---@param options CharacterObservationsOptions
---@return CharacterObservations
function ns.CreateCharacterObservations(options)

    local cache = {} ---@type table<string, CharacterObservationCacheEntry> @Keyed by GUID, or `who:region:fullName`.
    local cacheCount = 0
    local pending = {} ---@type { token: UnitToken, guid: string }[]
    local pendingGUIDs = {} ---@type table<string, true>
    local whoPending = {} ---@type table<string, CharacterWhoObservation>
    local whoOrder = {} ---@type string[]
    local classIds ---@type table<string, number>? @Class file names to class IDs, built on first use.
    local whoPatterns ---@type string[]? @Patterns of the localized chat replies to `/who`.
    local generation = 0 -- invalidates timers from an earlier start
    local scanIndex = 1
    local nextScan = 0
    local active = false
    local inspection ---@type CharacterObservationInspection?
    local whoScheduled = false

    ---@type CharacterObservations
    local api = {} ---@diagnostic expect-line: missing-fields

    ---@param token UnitToken
    ---@return CharacterObservation?
    local function GetIdentity(token)
        if not IsTrue(UnitIsPlayer(token)) then
            return
        end
        local guid = UnitGUID(token)
        local realmId = GetGUIDRealmID(guid)
        local home, homeGUID = GetHomeRealm()
        local rawName, rawSurname = UnitNameUnmodified(token)
        local name = GetText(rawName, 48)
        -- Forever's second value is the surname. An unreadable one rejects the sighting: the first name alone is another character.
        local hasSurname = issecretvalue(rawSurname) or (rawSurname ~= nil and rawSurname ~= "")
        local surname = hasSurname and GetText(rawSurname, 48) or nil
        local classId = GetInteger(select(3, UnitClass(token)), 1, MAX_CLASS_ID)
        local raceId = GetInteger(select(3, UnitRace(token)), 1, 1000)
        local level = GetInteger(UnitLevel(token), 1, 255)
        local build = GetBuild()
        local observedAt = GetObservedAt()
        if not guid
            or not realmId
            or not home
            or not name
            or name == UNKNOWNOBJECT
            or not IsSingleWord(name)
            or (hasSurname and (not surname or not IsSingleWord(surname)))
            or not classId
            or not raceId
            or not level
            or not build
            or not observedAt then
            return
        end
        local guildName, guildSameRuleset ---@type string?, boolean?
        if IsGuildProtocolSupported(options) then
            guildName = GetText(GetGuildInfo(token), 64)
            if guildName then
                local _, instanceType = IsInInstance()
                guildSameRuleset = guid == homeGUID or instanceType == "none" or instanceType == "party" or instanceType == "raid"
            end
        end
        local sex, faction = UnitSex(token), UnitFactionGroup(token)
        return {
            schemaVersion = SCHEMA_VERSION,
            build = build,
            observedAt = observedAt,
            source = guid == homeGUID and "self" or "observed",
            guid = guid,
            name = name,
            surname = surname,
            realmName = realmId == home.guidRealmId and home.name or nil,
            classId = classId,
            raceId = raceId,
            level = level,
            gender = not issecretvalue(sex) and sex and GENDERS[sex] or 0,
            faction = not issecretvalue(faction) and FACTIONS[faction] or 0,
            homeRealm = home,
            guildName = guildName,
            guildSameRuleset = guildSameRuleset,
        }
    end

    ---@param token UnitToken
    ---@param observedAt? number
    ---@return CharacterObservationTalents?
    local function GetTalents(token, observedAt)
        local values = options.ReadTalents(token)
        if not observedAt or not values or values.kind ~= 0 then
            return
        end
        local entries = {} ---@type number[][]
        local traits = values --[[@as number[][] ]] -- the entries are `{ nodeId, entryId, rank }`, beacon's type only declares `kind`
        for index, entry in ipairs(traits) do
            if not GetInteger(entry[1], 1, MAX_INTEGER) or not GetInteger(entry[2], 1, MAX_INTEGER) or not GetInteger(entry[3], 1, 255) then
                return
            end
            entries[index] = { entry[1], entry[2], entry[3] }
        end
        return { observedAt = observedAt, complete = true, kind = "traits", entries = entries }
    end

    ---@param data table
    ---@return string?
    local function Encode(data)
        local body = options.Encode(data)
        if body and #body <= MAX_BODY_BYTES then
            return body
        end
    end

    ---@param data CharacterObservation|CharacterWhoObservation
    ---@param key? string @Defaults to the observation's GUID.
    ---@return boolean queued
    local function Queue(data, key)
        local body = Encode(data)
        return body ~= nil and options.Queue(MESSAGE_KIND, body, key or data.guid)
    end

    ---@param token UnitToken
    ---@param expectedGUID string
    ---@param talents? CharacterObservationTalents
    local function Enrich(token, expectedGUID, talents)
        local data = GetIdentity(token)
        if not data or data.guid ~= expectedGUID then
            return
        end
        local entry = cache[expectedGUID]
        if not entry or data.level < entry.level then
            return
        end
        data.equipment = GetEquipment(token, data.observedAt)
        data.talents = talents or (token == "player" and GetTalents(token, data.observedAt)) or nil
        if not data.equipment and not data.talents then
            return
        end
        local fingerprint = Encode({
            equipment = data.equipment and {
                complete = data.equipment.complete,
                items = data.equipment.items,
            },
            talents = data.talents and data.talents.entries,
        })
        if fingerprint and fingerprint ~= entry.fingerprint and Queue(data) then
            entry.fingerprint = fingerprint
            entry.equipment, entry.talents = data.equipment, data.talents
            entry.guildName, entry.guildSameRuleset = data.guildName, data.guildSameRuleset
        end
    end

    --- Caches the observation, replacing the oldest entry once the cache is full.
    ---@param data CharacterObservation|CharacterWhoObservation
    ---@param key? string @Defaults to the observation's GUID.
    ---@return CharacterObservationCacheEntry
    local function Remember(data, key)
        key = key or data.guid
        if not cache[key] then
            if cacheCount >= MAX_CACHE then
                local oldestKey, oldestAt ---@type string?, number?
                for cacheKey, entry in pairs(cache) do
                    if not oldestAt or entry.at < oldestAt then
                        oldestKey, oldestAt = cacheKey, entry.at
                    end
                end
                if oldestKey then
                    cache[oldestKey] = nil
                    cacheCount = cacheCount - 1
                end
            end
            cacheCount = cacheCount + 1
        end
        ---@class CharacterObservationCacheEntry
        ---@field public fingerprint? string @The encoded equipment and talents last queued.
        ---@field public equipment? CharacterObservationEquipment
        ---@field public talents? CharacterObservationTalents
        ---@field public inspectedAt? number
        local entry = {
            level = data.level,
            at = GetTime(),
            guildName = data.guildName,
            guildSameRuleset = data.guildSameRuleset,
        }
        cache[key] = entry
        return entry
    end

    function api.Observe(token)
        if not active or not options.IsArmed() then
            return
        end
        local data = GetIdentity(token)
        if not data then
            return
        end
        local entry, now = cache[data.guid], GetTime()
        if entry and data.level < entry.level then
            return
        end
        if not entry or data.level > entry.level or now - entry.at >= REFRESH_SECONDS
            or data.guildName ~= entry.guildName or data.guildSameRuleset ~= entry.guildSameRuleset then
            local isRecent = entry and data.level == entry.level and now - entry.at < REFRESH_SECONDS
            if isRecent then
                -- The transport replaces waiting bodies by GUID, so the successful inspection evidence is kept.
                data.equipment, data.talents = entry.equipment, entry.talents
            end
            if not Queue(data) then
                return
            end
            if isRecent then
                -- A guild-only change must not schedule another equipment and talent inspection.
                entry.guildName, entry.guildSameRuleset = data.guildName, data.guildSameRuleset
            else
                entry = Remember(data)
            end
        end
        if token == "player" then
            Enrich(token, data.guid)
        elseif not entry.fingerprint
            and not pendingGUIDs[data.guid]
            and (not inspection or inspection.guid ~= data.guid)
            and (not entry.inspectedAt or now - entry.inspectedAt >= INSPECT_RETRY_SECONDS)
            and #pending < MAX_PENDING then
            pending[#pending + 1] = { token = token, guid = data.guid }
            pendingGUIDs[data.guid] = true
        end
    end

    ---@return table<string, number>
    local function GetClassIds()
        if not classIds then
            classIds = {}
            for id = 1, MAX_CLASS_ID do
                local _, classFile = GetClassInfo(id)
                local filename = GetText(classFile, 64)
                if filename then
                    classIds[filename] = id
                end
            end
        end
        return classIds
    end

    --- Reads the structured results, for both the Who window and the localized chat-only replies.
    function api.ObserveWhoResults()
        if not active or not options.IsArmed() or not RegionalUniqueNamesEnabled() then
            return
        end
        local count = GetInteger(C_FriendList.GetNumWhoResults(), 1, MAX_WHO_PENDING)
        local regionId = GetInteger(GetCurrentRegion(), 1, 5)
        local observedAt = GetObservedAt()
        local build = GetBuild()
        if not count or not regionId or not observedAt or not build then
            return
        end
        local classIdByFile = GetClassIds()
        for index = 1, count do
            local info = C_FriendList.GetWhoInfo(index)
            if not issecretvalue(info) and info then
                local fullName = GetText(info.fullName, 97)
                local name, surname ---@type string?, string?
                if fullName then
                    name, surname = fullName:match("^([^%s:%-]+) ([^%s:%-]+)$")
                    name = name or (IsSingleWord(fullName) and fullName or nil)
                end
                local hasSurname = surname ~= nil
                name, surname = GetText(name, 48), surname and GetText(surname, 48) or nil
                local filename = GetText(info.filename, 64)
                local classId = filename and classIdByFile[filename]
                local level = GetInteger(info.level, 1, 255)
                if fullName and name and (not hasSurname or surname) and classId and level then
                    local key = format("who:%d:%s", regionId, fullName)
                    local entry, waiting = cache[key], whoPending[key]
                    local guildName ---@type string?
                    if IsGuildProtocolSupported(options) then
                        guildName = GetText(info.fullGuildName, 64)
                        if guildName and not guildName:find("%S") then
                            guildName = nil
                        end
                    end
                    if (not entry or level > entry.level or (level == entry.level and (GetTime() - entry.at >= REFRESH_SECONDS or guildName ~= entry.guildName)))
                        and (not waiting or level >= waiting.level)
                        and (waiting or #whoOrder < MAX_WHO_PENDING) then
                        if not waiting then
                            whoOrder[#whoOrder + 1] = key
                        end
                        whoPending[key] = {
                            schemaVersion = WHO_SCHEMA_VERSION,
                            source = "who",
                            guildName = guildName,
                            build = build,
                            observedAt = observedAt,
                            regionId = regionId,
                            name = name,
                            surname = surname,
                            classId = classId,
                            level = level,
                        }
                    end
                end
            end
        end
    end

    ---@param message any
    ---@return boolean
    local function IsWhoMessage(message)
        if issecretvalue(message) or type(message) ~= "string" then
            return false
        end
        if not whoPatterns then
            whoPatterns = {}
            local util = ns:GetModule("Util") ---@type UtilModule
            for _, text in ipairs({ WHO_LIST_FORMAT, WHO_LIST_GUILD_FORMAT }) do
                local pattern = util:FormatToPattern(text)
                if pattern then
                    whoPatterns[#whoPatterns + 1] = format("^%s$", pattern)
                end
            end
        end
        for _, pattern in ipairs(whoPatterns) do
            if message:match(pattern) then
                return true
            end
        end
        return false
    end

    function api.Preempt()
        -- A duel replaces the outstanding background request. Its late INSPECT_READY can't enrich another subject.
        inspection = nil
    end

    function api.OnInspectReady(guid)
        local current = inspection
        if not current
            or issecretvalue(guid)
            or current.guid ~= guid
            or options.IsInspectBusy()
            or not IsUnitGUID(current.token, guid) then
            return
        end
        current.talents = GetTalents(current.token, GetObservedAt())
        current.readyAt = GetTime()
    end

    local function ScheduleWhoResults()
        if whoScheduled then
            return
        end
        whoScheduled = true
        local ownGeneration = generation
        -- Chat replies update the shared result cache one row at a time, so the results are read after the batch.
        C_Timer.After(0, function()
            if active and generation == ownGeneration then
                whoScheduled = false
                api.ObserveWhoResults()
            end
        end)
    end

    ---@param event WowEvent
    ---@param arg1? any @The unit token or the system message, depending on the event.
    local function OnEvent(event, arg1)
        if event == "WHO_LIST_UPDATE" or (event == "CHAT_MSG_SYSTEM" and IsWhoMessage(arg1)) then
            ScheduleWhoResults()
        elseif event == "CHAT_MSG_SYSTEM" then
            return
        elseif event == "NAME_PLATE_UNIT_ADDED" then
            api.Observe(arg1)
        elseif event == "UPDATE_MOUSEOVER_UNIT" then
            api.Observe("mouseover")
        elseif event == "PLAYER_TARGET_CHANGED" then
            api.Observe("target")
        else
            api.Observe("player")
            if event == "PLAYER_ENTERING_WORLD" then
                api.Preempt()
            end
        end
    end

    local function SendWhoObservations()
        for _ = 1, WHO_SENDS_PER_TICK do
            local key = whoOrder[1]
            local data = key and whoPending[key]
            if not data or not Queue(data, key) then
                break
            end
            Remember(data, key)
            whoPending[key] = nil
            table.remove(whoOrder, 1)
        end
    end

    ---@param now number
    local function UpdateInspection(now)
        if not inspection then
            return
        end
        if options.IsInspectBusy() or not IsUnitGUID(inspection.token, inspection.guid) then
            inspection = nil
        elseif inspection.readyAt and now - inspection.readyAt >= GEAR_SECONDS then
            Enrich(inspection.token, inspection.guid, inspection.talents)
            inspection = nil
        elseif not inspection.readyAt and now - inspection.requestedAt >= INSPECT_SECONDS then
            inspection = nil
        end
    end

    ---@param now number
    local function StartNextInspection(now)
        if inspection or options.IsInspectBusy() or InCombatLockdown() then
            return
        end
        local candidate = table.remove(pending, 1) ---@type { token: UnitToken, guid: string }?
        if not candidate then
            return
        end
        pendingGUIDs[candidate.guid] = nil
        if not IsUnitGUID(candidate.token, candidate.guid) or not IsTrue(CanInspect(candidate.token)) then
            return
        end
        local entry = cache[candidate.guid]
        if entry then
            entry.inspectedAt = now
        end
        ---@class CharacterObservationInspection
        ---@field public readyAt? number @Set by `INSPECT_READY`.
        ---@field public talents? CharacterObservationTalents
        local current = {
            token = candidate.token,
            guid = candidate.guid,
            requestedAt = now,
        }
        inspection = current
        NotifyInspect(candidate.token)
    end

    ---@param ownGeneration number
    local function Tick(ownGeneration)
        if not active or generation ~= ownGeneration then
            return
        end
        if not options.IsArmed() then
            api.Stop()
            return
        end
        local now = GetTime()
        SendWhoObservations()
        UpdateInspection(now)
        if now >= nextScan then
            nextScan = now + SCAN_SECONDS
            for _ = 1, 4 do
                api.Observe(SCAN_UNITS[scanIndex])
                scanIndex = scanIndex % #SCAN_UNITS + 1
            end
        end
        StartNextInspection(now)
        C_Timer.After(TICK_SECONDS, function()
            Tick(ownGeneration)
        end)
    end

    function api.Stop()
        active, inspection, whoScheduled = false, nil, false
        generation = generation + 1
        options.Callback:UnregisterCallback(OnEvent)
        cache, pending, pendingGUIDs, cacheCount = {}, {}, {}, 0
        whoPending, whoOrder = {}, {}
        options.CancelQueued()
    end

    function api.Update()
        if not options.IsArmed() then
            if active then
                api.Stop()
            end
            return
        end
        if active then
            return
        end
        active, generation, nextScan = true, generation + 1, 0
        options.Callback:RegisterEvent(
            OnEvent,
            "NAME_PLATE_UNIT_ADDED",
            "WHO_LIST_UPDATE",
            "CHAT_MSG_SYSTEM",
            "UPDATE_MOUSEOVER_UNIT",
            "PLAYER_TARGET_CHANGED",
            "GROUP_ROSTER_UPDATE",
            "PLAYER_ENTERING_WORLD",
            "PLAYER_LEVEL_UP",
            "PLAYER_EQUIPMENT_CHANGED",
            "TRAIT_CONFIG_UPDATED"
        )
        api.Observe("player")
        api.Observe("target")
        local ownGeneration = generation
        C_Timer.After(TICK_SECONDS, function()
            Tick(ownGeneration)
        end)
    end

    return api
end
