-- Insta360 Link PTZ Control Module
-- Controls pan/tilt via UVC protocol using uvc-util
-- Continuous movement while key is held

local M = {}

-- State
local config = nil
local currentPan = 0
local currentTilt = 0
local moveTimer = nil
local moveDirection = { pan = 0, tilt = 0 }

-- Initialize with config
function M.init(cfg)
    config = cfg.insta360

    -- Verify uvc-util exists
    local f = io.open(config.uvcUtil, "r")
    if f then
        f:close()
        hs.printf("[Insta360] uvc-util found at %s", config.uvcUtil)
    else
        hs.printf("[Insta360] WARNING: uvc-util not found at %s", config.uvcUtil)
        hs.printf("[Insta360] Run: ./scripts/build-uvc-util.sh")
    end

    -- Sync current position from camera
    M.syncPosition()
end

-- Get current position from camera
function M.syncPosition()
    local cmd = string.format('%s -I %d -g pan-tilt-abs', config.uvcUtil, config.deviceIndex)
    local output, status = hs.execute(cmd)
    if status and output then
        local pan, tilt = output:match("pan=([%-]?%d+),tilt=([%-]?%d+)")
        if pan and tilt then
            currentPan = tonumber(pan)
            currentTilt = tonumber(tilt)
            hs.printf("[Insta360] Synced position: pan=%d, tilt=%d", currentPan, currentTilt)
        end
    end
end

-- Execute pan/tilt command
local function setPanTilt(pan, tilt)
    -- Clamp to camera limits
    pan = math.max(-648000, math.min(648000, pan))
    tilt = math.max(-648000, math.min(648000, tilt))

    currentPan = pan
    currentTilt = tilt

    local cmd = string.format(
        '%s -I %d -s pan-tilt-abs="{%d, %d}"',
        config.uvcUtil,
        config.deviceIndex,
        math.floor(pan),
        math.floor(tilt)
    )

    hs.task.new("/bin/bash", nil, {"-c", cmd}):start()
end

-- Continuous movement tick
local function moveTick()
    if moveDirection.pan == 0 and moveDirection.tilt == 0 then
        return
    end

    local speed = config.moveSpeed or 1800  -- arc-seconds per tick (0.5 degrees)
    local newPan = currentPan + (moveDirection.pan * speed)
    local newTilt = currentTilt + (moveDirection.tilt * speed)

    setPanTilt(newPan, newTilt)
end

-- Start continuous movement
local function startMoving()
    if moveTimer then return end

    local interval = config.moveInterval or 0.05  -- 50ms = 20 updates/sec
    moveTimer = hs.timer.doEvery(interval, moveTick)
    moveTick()  -- immediate first tick
end

-- Stop continuous movement
local function stopMoving()
    if moveTimer then
        moveTimer:stop()
        moveTimer = nil
    end
    hs.printf("[Insta360] Pan: %.0f, Tilt: %.0f", currentPan, currentTilt)
end

-- Direction controls (called on key down)
function M.startPanLeft()
    moveDirection.pan = -1
    startMoving()
end

function M.startPanRight()
    moveDirection.pan = 1
    startMoving()
end

function M.startTiltUp()
    moveDirection.tilt = 1
    startMoving()
end

function M.startTiltDown()
    moveDirection.tilt = -1
    startMoving()
end

-- Stop controls (called on key up)
function M.stopPan()
    moveDirection.pan = 0
    if moveDirection.tilt == 0 then
        stopMoving()
    end
end

function M.stopTilt()
    moveDirection.tilt = 0
    if moveDirection.pan == 0 then
        stopMoving()
    end
end

-- Legacy single-step functions (for compatibility)
function M.panLeft()
    setPanTilt(currentPan - (config.panStep or 3600), currentTilt)
    hs.printf("[Insta360] Pan: %.0f, Tilt: %.0f", currentPan, currentTilt)
end

function M.panRight()
    setPanTilt(currentPan + (config.panStep or 3600), currentTilt)
    hs.printf("[Insta360] Pan: %.0f, Tilt: %.0f", currentPan, currentTilt)
end

function M.tiltUp()
    setPanTilt(currentPan, currentTilt + (config.tiltStep or 3600))
    hs.printf("[Insta360] Pan: %.0f, Tilt: %.0f", currentPan, currentTilt)
end

function M.tiltDown()
    setPanTilt(currentPan, currentTilt - (config.tiltStep or 3600))
    hs.printf("[Insta360] Pan: %.0f, Tilt: %.0f", currentPan, currentTilt)
end

-- Center/reset position
function M.center()
    if moveTimer then
        moveTimer:stop()
        moveTimer = nil
    end
    moveDirection = { pan = 0, tilt = 0 }
    setPanTilt(0, 0)
    hs.alert.show("Insta360: Centered", 0.5)
end

-- Show current position
function M.showStatus()
    local panDeg = currentPan / 3600
    local tiltDeg = currentTilt / 3600
    hs.alert.show(string.format("Insta360: Pan %.1f° Tilt %.1f°", panDeg, tiltDeg), 1)
end

return M
