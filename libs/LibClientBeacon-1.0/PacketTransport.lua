local ns = select(2, ...) ---@class ns @The addon namespace.

-- Configurable optical transport. Application records remain opaque byte strings.
-- Match the owner file's minor version; an older embedded copy must not replace a newer implementation.
-- The addon's error boundary, when this copy is embedded in Raider.IO.
local safety = type(ns) == "table" and ns.Safety or nil
local C_Timer = safety and safety.Timers("beacon") or C_Timer

local MINOR = 8
---@class LibClientBeacon-1.0
local lib,
---@type number?
minor = LibStub("LibClientBeacon-1.0")
if minor ~= MINOR or lib.packetTransportMinor == MINOR then
    return
end

lib.packetTransportMinor = MINOR
local band, bxor, rshift = bit.band, bit.bxor, bit.rshift
local MAX_APPLICATION_BYTES, MAX_QUEUED_BYTES = 65531, 1048576
-- Urgent holds event beacons; a burst of moments (deaths, kills, encounter results) must not refuse the next one.
local MAX_WAITING, MAX_URGENT = 32, 32
local PACKET_OVERHEAD, REFERENCE_CELLS = 24, 4
local CALIBRATED_CELLS = 18
local DEFINITION_VERSION = 1
local FIXED_PACKET_VERSION, VARIABLE_PACKET_VERSION = 1, 2
local CALIBRATED_PACKET_VERSION = 3
---@type table<LibClientBeaconOpticalFormat, number>
local TRANSPORT_VERSIONS = { ["cells-v1"] = FIXED_PACKET_VERSION, ["cells-v2"] = VARIABLE_PACKET_VERSION, ["cells-v3"] = CALIBRATED_PACKET_VERSION }
local MIN_PACKET_BYTES, MAX_PACKET_BYTES = PACKET_OVERHEAD + 1, 512
local MAX_GRID_DIMENSION, MAX_CELL_PIXELS, MAX_OFFSET_PIXELS = 1024, 4, 8192
local MIN_HOLD_FRAMES, MAX_HOLD_FRAMES = 2, 8
local MIN_HOLD_MS, MAX_HOLD_MS = 1000 / 30, 1000
local DEFAULT_CYCLES = 2
local UINT32 = 4294967296

---@param value any @Untrusted.
---@param low number
---@param high number
---@return boolean @Whether the value is a whole number from `low` to `high`.
local function Integer(value, low, high)
    return type(value) == "number" and value == floor(value) and value >= low and value <= high
end

---@param options LibClientBeaconPacketOptions
---@param message? LibClientBeaconQueuedMessage
---@param session number @Reported for a message that has no session of its own yet.
local function Interrupted(options, message, session)
    if options.Observe and message then
        options.Observe("interrupted", message.eventType, message.kind, message.sessionId or session)
    end
end

---@param value number
---@return string bytes @Two bytes, big-endian.
local function U16(value)
    return string.char(floor(value / 256) % 256, value % 256)
end

---@param value number
---@return string bytes @Four bytes, big-endian.
local function U32(value)
    return U16(floor(value / 65536)) .. U16(value % 65536)
end

---@param bytes string
---@return number crc CRC-16/CCITT-FALSE: poly 0x1021, init 0xFFFF, no reflection, no xorout.
local function CRC16(bytes)
    local crc = 65535
    for index = 1, #bytes do
        crc = bxor(crc, bytes:byte(index) * 256)
        for _ = 1, 8 do
            crc = band(crc >= 32768 and bxor(crc * 2, 0x1021) or crc * 2, 65535)
        end
    end
    return crc
end

local crcTable = {} ---@type table<number, number> @The CRC-32 of each byte value, 0 to 255.
for value = 0, 255 do
    local crc = value
    for _ = 1, 8 do
        crc = band(crc, 1) == 1 and bxor(rshift(crc, 1), 0xEDB88320) or rshift(crc, 1)
    end
    crcTable[value] = crc
end

---@param bytes string
---@return number crc CRC-32/IEEE.
local function CRC32(bytes)
    local crc = 0xFFFFFFFF
    for index = 1, #bytes do
        crc = bxor(rshift(crc, 8), crcTable[band(bxor(crc, bytes:byte(index)), 255)])
    end
    return bxor(crc, 0xFFFFFFFF) % UINT32
end

---@alias LibClientBeaconOpticalFormat
---|"cells-v1" @Fixed-size packets.
---|"cells-v2" @Variable-size packets.
---|"cells-v3" @Variable-size packets with RGB4 calibration cells.

---@alias LibClientBeaconAnchorX "left"|"middle"|"right"

---@alias LibClientBeaconAnchorY "top"|"middle"|"bottom"

---@class LibClientBeaconGeometry
---@field public columns number @Whole number, 1 to 1024.
---@field public rows number @Whole number, 1 to 1024.
---@field public cellWidthPx number @Physical pixels, 1 to 4.
---@field public cellHeightPx number @Physical pixels, 1 to 4.

---@class LibClientBeaconEncoding
---@field public mode "mono"|"rgb"
---@field public bitsPerChannel number @1, 2, 4 or 8. `mono` requires 1 and `cells-v3` requires `rgb` with 4.

---@class LibClientBeaconPlacement
---@field public anchorX LibClientBeaconAnchorX
---@field public anchorY LibClientBeaconAnchorY
---@field public offsetXPx number @Added after anchoring, positive to the right. Whole number, -8192 to 8192.
---@field public offsetYPx number @Added after anchoring, positive downwards. Whole number, -8192 to 8192.

---@class LibClientBeaconTiming @How long a packet stays visible. Both conditions must hold.
---@field public minHoldFrames number @Rendered frames, 2 to 8.
---@field public minHoldMs number @Milliseconds, 1000/30 to 1000.

---@class LibClientBeaconDefinition @A packet transport definition, as the owner supplies it.
---@field public definitionVersion number @Must be 1.
---@field public opticalFormat LibClientBeaconOpticalFormat
---@field public geometry LibClientBeaconGeometry
---@field public encoding LibClientBeaconEncoding
---@field public placement LibClientBeaconPlacement
---@field public timing LibClientBeaconTiming

---@class LibClientBeaconLayout @The validated copy of a definition, which `ValidatePacketDefinition` returns.
---@field public columns number
---@field public rows number
---@field public cellWidth number @Physical pixels.
---@field public cellHeight number @Physical pixels.
---@field public width number @The whole rectangle, in physical pixels.
---@field public height number @The whole rectangle, in physical pixels.
---@field public channels number @1 for `mono`, 3 for `rgb`.
---@field public bits number @Bits per channel.
---@field public capacity number @Bytes in the largest packet, 25 to 512.
---@field public referenceCells number @Leading cells that carry no data: 4, or 18 for `cells-v3`.
---@field public version number @The packet version: 1, 2 or 3.
---@field public anchorX LibClientBeaconAnchorX
---@field public anchorY LibClientBeaconAnchorY
---@field public offsetX number @Physical pixels.
---@field public offsetY number @Physical pixels.
---@field public minHoldFrames number
---@field public minHoldMs number

--- Checks every field of a definition and copies it into a layout.
---@param value LibClientBeaconDefinition @Untrusted.
---@return LibClientBeaconLayout? layout
---@return string? reason @Why the definition was refused.
local function ValidateDefinition(value)
    if type(value) ~= "table" or value.definitionVersion ~= DEFINITION_VERSION or not TRANSPORT_VERSIONS[value.opticalFormat] then
        return nil, "unsupported beacon transport definition"
    end
    local g, e, p, t = value.geometry, value.encoding, value.placement, value.timing
    if type(g) ~= "table" or type(e) ~= "table" or type(p) ~= "table" or type(t) ~= "table" then
        return nil, "incomplete beacon transport definition"
    end
    if not Integer(g.columns, 1, MAX_GRID_DIMENSION)
        or not Integer(g.rows, 1, MAX_GRID_DIMENSION)
        or not Integer(g.cellWidthPx, 1, MAX_CELL_PIXELS)
        or not Integer(g.cellHeightPx, 1, MAX_CELL_PIXELS) then
        return nil, "invalid beacon geometry"
    end
    if (e.mode ~= "mono" and e.mode ~= "rgb")
        or (e.bitsPerChannel ~= 1 and e.bitsPerChannel ~= 2 and e.bitsPerChannel ~= 4 and e.bitsPerChannel ~= 8)
        or (e.mode == "mono" and e.bitsPerChannel ~= 1) then
        return nil, "invalid beacon encoding"
    end
    if value.opticalFormat == "cells-v3" and (e.mode ~= "rgb" or e.bitsPerChannel ~= 4) then
        return nil, "calibrated beacon requires RGB4"
    end
    if (p.anchorX ~= "left" and p.anchorX ~= "middle" and p.anchorX ~= "right")
        or (p.anchorY ~= "top" and p.anchorY ~= "middle" and p.anchorY ~= "bottom")
        or not Integer(p.offsetXPx, -MAX_OFFSET_PIXELS, MAX_OFFSET_PIXELS)
        or not Integer(p.offsetYPx, -MAX_OFFSET_PIXELS, MAX_OFFSET_PIXELS) then
        return nil, "invalid beacon placement"
    end
    if not Integer(t.minHoldFrames, MIN_HOLD_FRAMES, MAX_HOLD_FRAMES)
        or type(t.minHoldMs) ~= "number"
        or t.minHoldMs ~= t.minHoldMs
        or t.minHoldMs < MIN_HOLD_MS
        or t.minHoldMs > MAX_HOLD_MS then
        return nil, "invalid beacon hold timing"
    end
    local channels = e.mode == "rgb" and 3 or 1
    local referenceCells = value.opticalFormat == "cells-v3" and CALIBRATED_CELLS or REFERENCE_CELLS
    local capacity = floor((g.columns * g.rows - referenceCells) * channels * e.bitsPerChannel / 8)
    if not Integer(capacity, MIN_PACKET_BYTES, MAX_PACKET_BYTES) then
        return nil, "beacon packet capacity must be 25-512 bytes"
    end
    -- Copy only validated scalar fields; active messages prevent reconfiguration.
    return {
        columns = g.columns,
        rows = g.rows,
        cellWidth = g.cellWidthPx,
        cellHeight = g.cellHeightPx,
        width = g.columns * g.cellWidthPx,
        height = g.rows * g.cellHeightPx,
        channels = channels,
        bits = e.bitsPerChannel,
        capacity = capacity,
        referenceCells = referenceCells,
        version = TRANSPORT_VERSIONS[value.opticalFormat],
        anchorX = p.anchorX,
        anchorY = p.anchorY,
        offsetX = p.offsetXPx,
        offsetY = p.offsetYPx,
        minHoldFrames = t.minHoldFrames,
        minHoldMs = t.minHoldMs,
    }
end

lib.ValidatePacketDefinition = ValidateDefinition

---@class LibClientBeaconPacketOptions @The callbacks a packet transport uses.
---@field public Debug fun(text: string) @Prints a line for the user.
---@field public Subscribe fun(callback: fun(), ...: string) @Calls back on each of the named game events.
---@field public Unsubscribe fun(callback: fun())
---@field public Trace? fun(stage: string, bytes?: string, details?: LibClientBeaconTraceDetails) @Receives every step, with the bytes when there are any.
---@field public Observe? fun(stage: LibClientBeaconStage, eventType?: number, kind?: number, sessionId?: number) @Scalar sender counts only.

---@class LibClientBeaconMessage @What `QueueMessage` accepts. The transport queues a copy, with every other field the caller set.
---@field public bytes? string @The application bytes, at most 65531. Without them `Build` supplies them.
---@field public Build? fun(referenceTime: number, queued: LibClientBeaconQueuedMessage): string? @Runs once, when the message is first sent. Packet ages count from `referenceTime`. Anything but a string drops the message.
---@field public GetSize? fun(message: LibClientBeaconMessage): number @The byte length `Build` will return, for admission. Without it the maximum is reserved.
---@field public priority? number @Lower values are sent first. Defaults to 0.
---@field public urgent? boolean @May interrupt a bulk message between packets. Urgent and bulk messages have separate limits.
---@field public cycles? number @Complete passes to send: 1 or 2. Defaults to 2.
---@field public pauseAfter? number @Seconds that bulk messages wait once this one has completed.
---@field public restartOnInterrupt? boolean @`false` keeps the message's position on a world or display change. Defaults to starting over.
---@field public dropOnInterrupt? boolean @Abandons the message on a world or display change.
---@field public timing? LibClientBeaconTiming @Replaces the definition's hold timing for this message.
---@field public definition? LibClientBeaconDefinition @Paints this message in another definition.
---@field public eventType? number @Passed to `Observe`.
---@field public kind? number @Passed to `Observe` and `Trace`.
---@field public key? string @Passed to `Trace`.

---@class LibClientBeaconQueuedMessage : LibClientBeaconMessage @The transport's copy of a message, as `InspectQueue` shows it.
---@field public layout? LibClientBeaconLayout @The validated copy of the message's own definition, which replaces `definition`.
---@field public frozen? string @The application bytes followed by their CRC32. This and the fields below are set when the message is first sent.
---@field public referenceAt? number @The `GetTime()` that packet ages count from.
---@field public messageId? number
---@field public sessionId? number @The sender session the message was built in.
---@field public offset? number @Bytes of `frozen` already painted in this pass.
---@field public cycle? number @The pass being painted, starting at 1.

---@class LibClientBeaconActiveMessage : LibClientBeaconQueuedMessage @The message being sent, or the bulk message that an urgent one interrupted. Its bytes are final.
---@field public frozen string
---@field public referenceAt number
---@field public messageId number
---@field public sessionId number
---@field public offset number
---@field public cycle number
---@field public firstPassCounted? boolean @`Observe` has been told about the first pass.

---@class LibClientBeaconPacketStatus : LibClientBeaconStatus @What a packet transport's `GetStatus` returns. The counters are cumulative and survive `Reset`.
---@field public nextSequence number @Always 0: a packet transport numbers no events.
---@field public queued number @Urgent messages held, including the one being sent.
---@field public streamPending number @Bulk messages held, including the one being sent or interrupted.
---@field public dropped number @Messages dropped since load.
---@field public lastEmitAt? number @`GetTime()` when the last packet was painted.
---@field public transportVersion number @The packet version of the configured definition.
---@field public configurationError? string
---@field public packetBytes? number @The packet capacity. This and the four sizes below are missing without a valid definition.
---@field public queuedBytes number @Bytes held by every queued message, including each CRC32.
---@field public cellWidthPx? number
---@field public cellHeightPx? number
---@field public beaconWidthPx? number
---@field public beaconHeightPx? number
---@field public sessionId number @The random sender session id that every packet carries.
---@field public messagesStarted number
---@field public messagesCompleted number @Messages whose every pass and final hold finished.
---@field public packetsPainted number
---@field public holdsCompleted number
---@field public payloadBytes number @Message bytes painted, including repeats and each CRC32.

--- Creates an independent sender with its own frame. It doesn't acquire the library's owner.
---@param options LibClientBeaconPacketOptions
---@param definition LibClientBeaconDefinition @An invalid one leaves `ConfigurationError` set.
---@return LibClientBeaconPacketTransport transport
function lib.CreatePacketTransport(options, definition)
    local layout, configurationError = ValidateDefinition(definition)
    -- `layout` is what the cells currently paint; a message may carry its own for one send.
    local configured = layout
    ---@class LibClientBeaconPacketTransport @The configurable packet sender. Application bytes are opaque to it.
    ---@field public TransportVersion number @The packet version of the configured definition: 1, 2 or 3.
    ---@field public ConfigurationError? string @Why the definition was refused. While it is set, every message is refused.
    local api = {
        TransportVersion = layout and layout.version or FIXED_PACKET_VERSION,
        CRC16 = CRC16,
        CRC32 = CRC32,
        ConfigurationError = configurationError,
    }
    local frame, cells, current, paused = nil, {}, nil, nil ---@type Frame?, Texture[], LibClientBeaconActiveMessage?, LibClientBeaconActiveMessage?
    local waiting, nextMessage, dropped, lastEmitAt = {}, 1, 0, nil ---@type LibClientBeaconQueuedMessage[], number, number, number?
    local session = random(0, 65535) * 65536 + random(0, 65535)
    if session == 0 then
        session = 1
    end
    local shownAt, shownFrames, generation, pausing = 0, 0, 0, false
    local appliedWidth, appliedHeight, geometryDirty, listening = nil, nil, true, false ---@type number?, number?, boolean, boolean
    local Continue ---@type fun()
    local suspended = false
    local counts = { messagesStarted = 0, messagesCompleted = 0, packetsPainted = 0, holdsCompleted = 0, payloadBytes = 0 }

    ---@param reason string
    ---@param quiet? boolean @Trace it without telling the user.
    local function Diagnostic(reason, quiet)
        if options.Trace then
            options.Trace("transport-error", nil, { sessionId = session, reason = reason })
        end
        if not quiet then
            options.Debug("Beacon transport: " .. reason)
        end
    end

    ---@return number? width @Physical pixels. Nothing when the client doesn't report a usable screen size.
    ---@return number? height
    function api.GetScreenPixels()
        if type(GetPhysicalScreenSize) ~= "function" then
            return nil
        end
        local width, height = GetPhysicalScreenSize()
        if Integer(width, 1, 65535) and Integer(height, 1, 65535) then
            return width, height
        end
    end

    ---@return string placement @Such as `"middle-right"`, or `"invalid"` without a valid definition.
    ---@return LibClientBeaconAlignment horizontal
    ---@return LibClientBeaconAlignment vertical
    function api.GetPlacement()
        if not configured then
            return "invalid", "start", "start"
        end
        local horizontal = { left = "start", middle = "center", right = "end" } ---@type table<LibClientBeaconAnchorX, LibClientBeaconAlignment>
        local vertical = { top = "start", middle = "center", bottom = "end" } ---@type table<LibClientBeaconAnchorY, LibClientBeaconAlignment>
        return configured.anchorY .. "-" .. configured.anchorX,
            horizontal[configured.anchorX],
            vertical[configured.anchorY]
    end

    --- Places a layout on the screen.
    ---@param target? LibClientBeaconLayout @Defaults to the layout the cells paint.
    ---@return number|false width @The screen width, or false when the screen size is unknown or the rectangle would leave the screen.
    ---@return number ... @After a width: the screen height, then the rectangle's left and top edges in physical pixels from the screen's top left.
    local function GetGeometry(target)
        local width, height = api.GetScreenPixels()
        if not width or not height then
            return false
        end
        target = target or layout
        assert(target)
        local x = target.anchorX == "right" and width - target.width
            or target.anchorX == "middle" and floor((width - target.width) / 2)
            or 0
        local y = target.anchorY == "bottom" and height - target.height
            or target.anchorY == "middle" and floor((height - target.height) / 2)
            or 0
        x, y = x + target.offsetX, y + target.offsetY
        if x < 0 or y < 0 or x + target.width > width or y + target.height > height then
            return false
        end
        return width, height, x, y
    end

    ---@return boolean applied
    local function ApplyGeometry()
        local width, height, x, y = GetGeometry()
        if not width or not height then
            return false
        end
        assert(frame)
        assert(layout)
        frame:SetScale(768 / height)
        frame:ClearAllPoints()
        -- Anchor to the screen edge the definition names. After its window is resized at launch the client can
        -- keep reporting the old width or height, and a frame placed from the top left with that size lands
        -- short of the edge where the receiver looks. An edge anchor needs only the inset.
        local right, bottom = layout.anchorX == "right", layout.anchorY == "bottom"
        local point = (bottom and "BOTTOM" or "TOP") .. (right and "RIGHT" or "LEFT")
        frame:SetPoint(
            point,
            nil,
            point,
            right and x + layout.width - width or x,
            bottom and height - y - layout.height or -y
        )
        appliedWidth, appliedHeight, geometryDirty = width, height, false
        return true
    end

    --- Sizes the frame and the cells for the layout, and hides every cell.
    local function LayoutCells()
        assert(frame)
        assert(layout)
        frame:SetSize(layout.width, layout.height)
        local count = layout.columns * layout.rows
        for index = 1, max(count, #cells) do
            local texture = cells[index]
            if index <= count then
                if not texture then
                    texture = frame:CreateTexture(nil, "ARTWORK")
                    texture:SetSnapToPixelGrid(false)
                    texture:SetTexelSnappingBias(0)
                    cells[index] = texture
                end
                texture:ClearAllPoints()
                texture:SetSize(layout.cellWidth, layout.cellHeight)
                texture:SetPoint(
                    "TOPLEFT",
                    frame,
                    "TOPLEFT",
                    (index - 1) % layout.columns * layout.cellWidth,
                    -floor((index - 1) / layout.columns) * layout.cellHeight
                )
                texture:SetColorTexture(0, 0, 0, 1)
                texture:Hide()
            else
                texture:Hide()
            end
        end
    end

    local function CreateFrameOnce()
        if frame then
            return
        end
        frame = CreateFrame("Frame")
        if safety then safety.GuardFrame("beacon", frame) end
        frame:Hide()
        frame:SetFrameStrata("TOOLTIP")
        frame:SetFrameLevel(10000)
        frame:EnableMouse(false)
        frame:SetIgnoreParentScale(true)
        frame:SetIgnoreParentAlpha(true)
        LayoutCells()
    end

    --- Creates the textures ahead of time, so the first message cannot cause a hitch during a fight.
    function api.Prewarm()
        CreateFrameOnce()
    end

    -- An idle owner can reuse one bounded texture pool across sequential optical profiles.
    ---@param value LibClientBeaconDefinition
    ---@return boolean accepted, string? reason
    function api.ConfigureDefinition(value)
        if current or paused or pausing or #waiting > 0 then
            return false, "transport busy"
        end
        local nextLayout, issue = ValidateDefinition(value)
        if not nextLayout then
            return false, issue
        end
        layout, configured, configurationError, api.ConfigurationError = nextLayout, nextLayout, nil, nil
        api.TransportVersion = nextLayout.version
        appliedWidth, appliedHeight, geometryDirty = nil, nil, true
        if frame then
            frame:Hide()
            LayoutCells()
        end
        return true
    end

    -- Repaint the cells for the next message's layout. Every packet of a message uses one layout,
    -- so a message with its own definition never changes how the others are painted.
    ---@param target? LibClientBeaconLayout
    local function Activate(target)
        if target == layout then
            return
        end
        layout = target
        appliedWidth, appliedHeight, geometryDirty = nil, nil, true
        if frame then
            frame:Hide()
            LayoutCells()
        end
    end

    ---@param bytes string @One packet.
    local function Paint(bytes)
        assert(layout)
        local levels, bitOffset = 2 ^ layout.bits - 1, 0
        local activeCells = layout.version ~= FIXED_PACKET_VERSION
                and layout.referenceCells + ceil(#bytes * 8 / (layout.channels * layout.bits))
            or layout.columns * layout.rows
        for index = 1, layout.columns * layout.rows do
            local texture = cells[index]
            if index > activeCells then
                texture:Hide()
            elseif index <= REFERENCE_CELLS then
                local value = (index == 2 or index == 3) and 1 or 0
                texture:SetColorTexture(value, value, value, 1)
                texture:Show()
            elseif index <= layout.referenceCells then
                local value = floor((index - REFERENCE_CELLS) * 255 / 15 + 0.5) / 255
                texture:SetColorTexture(value, value, value, 1)
                texture:Show()
            else
                local color = {} ---@type number[]
                for channel = 1, layout.channels do
                    local value = 0
                    for _ = 1, layout.bits do
                        local byte = bytes:byte(floor(bitOffset / 8) + 1) or 0
                        value = value * 2 + floor(byte / 2 ^ (7 - bitOffset % 8)) % 2
                        bitOffset = bitOffset + 1
                    end
                    color[channel] = floor(value * 255 / levels + 0.5) / 255
                end
                texture:SetColorTexture(color[1], color[2] or color[1], color[3] or color[1], 1)
                texture:Show()
            end
        end
    end

    ---@param message? LibClientBeaconActiveMessage
    local function Restart(message)
        if message and message.restartOnInterrupt ~= false then
            message.offset, message.cycle = 0, 1
        end
    end

    local function OnRestartEvent()
        if options.Trace then
            options.Trace("restart", nil, { sessionId = session, messageId = current and current.messageId })
        end
        geometryDirty = true
        -- A message that asked to be dropped is abandoned whole: what it painted may not have been seen.
        ---@param message? LibClientBeaconQueuedMessage
        ---@return boolean? abandoned
        local function Abandoned(message)
            if message and message.dropOnInterrupt then
                Interrupted(options, message, session)
                return true
            end
        end
        if Abandoned(current) then
            current = nil
        end
        if Abandoned(paused) then
            paused = nil
        end
        for index = #waiting, 1, -1 do
            if Abandoned(waiting[index]) then
                table.remove(waiting, index)
            end
        end
        Restart(current)
        Restart(paused)
    end

    ---@param enabled boolean
    local function Listen(enabled)
        if enabled == listening then
            return
        end
        listening = enabled
        if enabled then
            options.Subscribe(OnRestartEvent, "PLAYER_ENTERING_WORLD", "DISPLAY_SIZE_CHANGED", "UI_SCALE_CHANGED")
        else
            options.Unsubscribe(OnRestartEvent)
        end
    end

    ---@return boolean valid @Whether the configured rectangle fits on the screen.
    function api.ValidatePlacement()
        return configured and GetGeometry(configured) and true or false
    end

    --- Suspending clears all work and refuses messages until it is lifted.
    ---@param value boolean
    function api.SetSuspended(value)
        suspended = value == true
        if suspended then
            api.Reset()
        end
    end

    --- Clears all work and hides the renderer. The counters and message identity carry on.
    function api.Reset()
        for _, message in ipairs(waiting) do
            Interrupted(options, message, session)
        end
        Interrupted(options, current, session)
        Interrupted(options, paused, session)
        if options.Trace then
            options.Trace("reset", nil, { sessionId = session, messageId = current and current.messageId, queued = #waiting })
        end
        generation = generation + 1
        current, paused, waiting, pausing = nil, nil, {}, false
        if frame then
            frame:SetScript("OnUpdate", nil)
            frame:Hide()
            for _, texture in ipairs(cells) do
                texture:Hide()
            end
        end
        Listen(false)
    end

    ---@param message LibClientBeaconMessage|LibClientBeaconQueuedMessage
    ---@return number bytes @What the message holds or reserves in the queue, including its CRC32.
    local function MessageSize(message)
        if message.frozen then
            return #message.frozen
        elseif type(message.bytes) == "string" then
            return #message.bytes + 4
        elseif message.GetSize then
            local ok, size = pcall(message.GetSize, message)
            if ok and Integer(size, 0, MAX_APPLICATION_BYTES) then
                return size + 4
            end
        end
        return MAX_APPLICATION_BYTES + 4
    end

    ---@return number urgent, number bulk, number bytes
    local function QueueUsage()
        local urgent, bulk, bytes = 0, 0, 0
        ---@param message? LibClientBeaconQueuedMessage
        local function Add(message)
            if message then
                if message.urgent then
                    urgent = urgent + 1
                else
                    bulk = bulk + 1
                end
                bytes = bytes + MessageSize(message)
            end
        end
        Add(current)
        Add(paused)
        for _, message in ipairs(waiting) do
            Add(message)
        end
        return urgent, bulk, bytes
    end

    --- Takes the waiting message with the lowest priority value.
    ---@param urgentOnly boolean
    ---@return LibClientBeaconActiveMessage? message @It becomes the current message, and `Prepare` sets its fields before a packet is shown.
    local function Select(urgentOnly)
        local selected, priority ---@type number?, number @`priority` is set together with `selected`.
        for index, message in ipairs(waiting) do
            if (not urgentOnly or message.urgent) and (not selected or (message.priority or 0) < priority) then
                selected, priority = index, message.priority or 0
            end
        end
        if selected then
            return table.remove(waiting, selected)
        end
    end

    --- Builds a message's bytes and freezes them, once.
    ---@param message LibClientBeaconQueuedMessage
    ---@return boolean prepared @False when the message was dropped.
    local function Prepare(message)
        if message.frozen then
            return true
        end
        local reference = GetTime()
        local bytes = message.bytes
        if bytes == nil and message.Build then
            local ok, result = pcall(message.Build, reference, message)
            bytes = ok and result or nil
        end
        if type(bytes) ~= "string" or #bytes > MAX_APPLICATION_BYTES then
            dropped = dropped + 1
            Diagnostic("invalid application message")
            if options.Observe then
                options.Observe("rejected", message.eventType, message.kind, session)
            end
            return false
        end
        if nextMessage >= UINT32 then
            -- A new random session prevents identity reuse on message-counter wrap.
            session = (session + random(1, 65535)) % UINT32
            if session == 0 then
                session = 1
            end
            nextMessage = 1
        end
        local checksum = CRC32(bytes)
        message.frozen = bytes .. U32(checksum)
        local _, _, queuedBytes = QueueUsage()
        if queuedBytes > MAX_QUEUED_BYTES then
            dropped = dropped + 1
            Diagnostic("built message exceeds queued byte limit")
            if options.Observe then
                options.Observe("rejected", message.eventType, message.kind, session)
            end
            return false
        end
        message.referenceAt, message.messageId, message.sessionId = reference, nextMessage, session
        message.offset, message.cycle = 0, 1
        nextMessage = nextMessage + 1
        counts.messagesStarted = counts.messagesStarted + 1
        if options.Observe then
            options.Observe("built", message.eventType, message.kind, session)
        end
        if options.Trace then
            options.Trace("message-built", message.frozen, {
                sessionId = message.sessionId,
                messageId = message.messageId,
                referenceAt = reference,
                total = #message.frozen,
                storedCrc = checksum,
                computedCrc = checksum,
                crcMatches = true,
                kind = message.kind,
                key = message.key,
            })
        end
        return true
    end

    local function ShowPacket()
        assert(current)
        Activate(current.layout or configured)
        local width, height = api.GetScreenPixels()
        if geometryDirty or width ~= appliedWidth or height ~= appliedHeight then
            if not ApplyGeometry() then
                if current.layout then
                    -- Only this message's own definition no longer fits; ordinary traffic keeps its queue.
                    Diagnostic("beacon rectangle is outside the physical display", true)
                    dropped = dropped + 1
                    Interrupted(options, current, session)
                    current = nil
                    Continue()
                    return
                end
                Diagnostic("beacon rectangle is outside the physical display")
                api.Reset()
                return
            end
        end
        assert(current)
        local age = floor((GetTime() - current.referenceAt) * 1000 + 0.5)
        if not Integer(age, 0, UINT32 - 1) then
            dropped = dropped + 1
            if options.Observe then
                options.Observe("rejected", current.eventType, current.kind, current.sessionId)
            end
            current = nil
            Continue()
            return
        end
        assert(layout)
        local payload = current.frozen:sub(current.offset + 1, current.offset + layout.capacity - PACKET_OVERHEAD)
        local bytes = "RB"
            .. string.char(layout.version, 0)
            .. U32(current.sessionId)
            .. U32(current.messageId)
            .. U16(#current.frozen)
            .. U16(current.offset)
            .. U16(#payload)
            .. U32(age)
            .. payload
        if layout.version == FIXED_PACKET_VERSION then
            bytes = bytes .. string.rep("\0", layout.capacity - 2 - #bytes)
        end
        local checksum = CRC16(bytes)
        bytes = bytes .. U16(checksum)
        Paint(bytes)
        if options.Trace then
            options.Trace("packet-painted", bytes, {
                sessionId = current.sessionId,
                messageId = current.messageId,
                offset = current.offset,
                total = #current.frozen,
                length = #payload,
                ageMs = age,
                cycle = current.cycle,
                storedCrc = checksum,
                computedCrc = checksum,
                crcMatches = true,
            })
        end
        counts.packetsPainted = counts.packetsPainted + 1
        counts.payloadBytes = counts.payloadBytes + #payload
        current.offset = current.offset + #payload
        if current.offset == #current.frozen then
            current.offset, current.cycle = 0, current.cycle + 1
        end
        shownAt, shownFrames, lastEmitAt = GetTime(), 0, GetTime()
        local timing = current.timing or layout
        assert(frame)
        frame:SetScript("OnUpdate", function()
            local now = GetTime()
            if now > shownAt then
                shownFrames = shownFrames + 1
            end
            if shownFrames >= timing.minHoldFrames and (now - shownAt) * 1000 + 0.000001 >= timing.minHoldMs then
                counts.holdsCompleted = counts.holdsCompleted + 1
                if options.Observe and current and current.cycle > 1 and not current.firstPassCounted then
                    current.firstPassCounted = true
                    options.Observe("firstPass", current.eventType, current.kind, current.sessionId)
                end
                Continue()
            end
        end)
        frame:Show()
    end

    function Continue()
        if current and current.cycle > (current.cycles or DEFAULT_CYCLES) then
            counts.messagesCompleted = counts.messagesCompleted + 1
            if options.Observe then
                options.Observe("completed", current.eventType, current.kind, current.sessionId)
            end
            if options.Trace then
                options.Trace("message-completed", nil, { sessionId = current.sessionId, messageId = current.messageId })
            end
            local pause = current.pauseAfter
            current = nil
            if pause and pause > 0 then
                pausing = true
                local token = generation
                C_Timer.After(pause, function()
                    if token == generation then
                        pausing = false
                        if not current then
                            Continue()
                        end
                    end
                end)
            end
        end
        if current and not current.urgent then
            local urgent = Select(true)
            if urgent then
                paused, current = current, urgent
            end
        end
        while true do
            if not current then
                current = Select(true)
                if not current and not pausing then
                    current, paused = paused, nil
                    current = current or Select(false)
                end
            end
            if not current then
                if frame then
                    frame:SetScript("OnUpdate", nil)
                    frame:Hide()
                end
                if not pausing and not waiting[1] then
                    Listen(false)
                end
                return
            end
            if Prepare(current) then
                break
            end
            current = nil
        end
        ShowPacket()
    end

    ---@param message LibClientBeaconMessage @Untrusted.
    ---@return boolean valid
    local function ValidateMessage(message)
        if type(message) ~= "table"
            or (type(message.bytes) ~= "string" and type(message.Build) ~= "function")
            or (message.bytes ~= nil and (type(message.bytes) ~= "string" or #message.bytes > MAX_APPLICATION_BYTES))
            or (message.priority ~= nil and (type(message.priority) ~= "number" or message.priority ~= message.priority or abs(
                message.priority
            ) == math.huge))
            or (message.cycles ~= nil and message.cycles ~= 1 and message.cycles ~= 2)
            or (message.pauseAfter ~= nil and (type(message.pauseAfter) ~= "number" or message.pauseAfter ~= message.pauseAfter or message.pauseAfter < 0 or message.pauseAfter == math.huge))
            or (message.GetSize ~= nil and type(message.GetSize) ~= "function")
            or (message.definition ~= nil and not ValidateDefinition(message.definition)) then
            return false
        end
        if message.timing ~= nil then
            local timing = message.timing
            if type(timing) ~= "table"
                or not Integer(timing.minHoldFrames, MIN_HOLD_FRAMES, MAX_HOLD_FRAMES)
                or type(timing.minHoldMs) ~= "number"
                or timing.minHoldMs ~= timing.minHoldMs
                or timing.minHoldMs < MIN_HOLD_MS
                or timing.minHoldMs > MAX_HOLD_MS then
                return false
            end
        end
        return true
    end

    -- Admit a batch atomically before any builder or rendering callback can run.
    ---@param messages LibClientBeaconMessage[]
    ---@return boolean accepted, string? reason
    function api.QueueMessages(messages)
        if suspended then
            return false, "transport suspended"
        end
        if configurationError then
            return false, configurationError
        end
        if type(messages) ~= "table" or #messages == 0 then
            return false, "invalid transport messages"
        end
        local urgent, bulk, bytes = QueueUsage()
        for _, message in ipairs(messages) do
            if not ValidateMessage(message) then
                return false, "invalid transport message"
            end
            if message.urgent then
                urgent = urgent + 1
            else
                bulk = bulk + 1
            end
            bytes = bytes + MessageSize(message)
        end
        if urgent > MAX_URGENT or bulk > MAX_WAITING or bytes > MAX_QUEUED_BYTES then
            dropped = dropped + #messages
            if options.Trace then
                options.Trace("queue-rejected", nil, { sessionId = session, reason = "transport queue full", dropped = #messages })
            end
            return false, "transport queue full"
        end
        if not api.GetScreenPixels() then
            return false, "unsupported"
        end
        -- Admission validates the current display without moving a packet still being held.
        -- ShowPacket applies placement only after both hold conditions are satisfied.
        local layouts = {} ---@type LibClientBeaconLayout[]
        for index, message in ipairs(messages) do
            layouts[index] = message.definition and ValidateDefinition(message.definition) or configured
            if not GetGeometry(layouts[index]) then
                -- A message's own definition is its caller's to report; only the configured one is the user's.
                Diagnostic("beacon rectangle is outside the physical display", message.definition ~= nil)
                return false, "beacon rectangle is outside the physical display"
            end
        end
        CreateFrameOnce()
        for index, message in ipairs(messages) do
            local pending = {} ---@type table<string, any> @A shallow copy, which becomes a `LibClientBeaconQueuedMessage`.
            ---@param key string
            ---@param value any
            for key, value in pairs(message) do
                pending[key] = value
            end
            -- The validated copy, so a caller's later edits to its definition table cannot reach a held packet.
            pending.definition, pending.layout = nil, message.definition and layouts[index] or nil
            if message.timing then
                pending.timing = { minHoldFrames = message.timing.minHoldFrames, minHoldMs = message.timing.minHoldMs }
            end
            waiting[#waiting + 1] = pending
            if options.Observe then
                options.Observe("queued", pending.eventType, pending.kind, session)
            end
            if options.Trace then
                options.Trace("message-queued", message.bytes, { sessionId = session, kind = message.kind, key = message.key })
            end
        end
        Listen(true)
        if not current then
            Continue()
        end
        return true
    end

    ---@param message LibClientBeaconMessage
    ---@return boolean accepted, string? reason
    function api.QueueMessage(message)
        return api.QueueMessages({ message })
    end

    -- Trusted owner hook. Both current and paused work have immutable encoded bytes.
    ---@generic A, B
    ---@param visitor fun(current: LibClientBeaconActiveMessage?, waiting: LibClientBeaconQueuedMessage[], paused: LibClientBeaconActiveMessage?): A?, B?
    ---@return A, B @What the visitor returned.
    function api.InspectQueue(visitor)
        return visitor(current, waiting, paused)
    end

    ---@return number count @Messages held, including the one being sent.
    function api.Pending()
        local urgent, bulk = QueueUsage()
        return urgent + bulk
    end

    --- Defers repositioning to the next packet.
    function api.InvalidateGeometry()
        geometryDirty = true
    end

    ---@return LibClientBeaconPacketStatus status
    function api.GetStatus()
        local urgent, bulk, queuedBytes = QueueUsage()
        local status = {
            nextSequence = 0,
            queued = urgent,
            streamPending = bulk,
            dropped = dropped,
            lastEmitAt = lastEmitAt,
            transportVersion = api.TransportVersion,
            configurationError = configurationError,
            packetBytes = configured and configured.capacity,
            queuedBytes = queuedBytes,
            cellWidthPx = configured and configured.cellWidth,
            cellHeightPx = configured and configured.cellHeight,
            beaconWidthPx = configured and configured.width,
            beaconHeightPx = configured and configured.height,
            suspended = suspended,
            sessionId = session,
        }
        for key, value in pairs(counts) do
            status[key] = value
        end
        return status
    end

    if configurationError then
        Diagnostic(configurationError)
    end
    return api
end
