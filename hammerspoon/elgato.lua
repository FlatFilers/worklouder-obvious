-- Elgato Key Light Control Module
-- Controls brightness via HTTP API on port 9123
-- Smooth animated transitions

local M = {}

-- State
local currentBrightness = 50
local targetBrightness = 50
local config = nil
local animationTimer = nil
local lastSentBrightness = nil
local throttleTime = 0

-- Easing function (ease-out cubic for smooth deceleration)
local function easeOutCubic(t)
    return 1 - math.pow(1 - t, 3)
end

-- Initialize with config
function M.init(cfg)
    config = cfg.elgato
    M.sync()
end

-- Sync current state from the light
function M.sync()
    local url = string.format("http://%s:9123/elgato/lights", config.ip)

    hs.http.asyncGet(url, nil, function(status, body, headers)
        if status == 200 and body then
            local data = hs.json.decode(body)
            if data and data.lights and data.lights[1] then
                currentBrightness = data.lights[1].brightness or 50
                targetBrightness = currentBrightness
                hs.printf("[Elgato] Synced brightness: %d%%", currentBrightness)
            end
        else
            hs.printf("[Elgato] Failed to sync (status %d) - check IP in config.lua", status)
        end
    end)
end

-- Send brightness to light (throttled to avoid overwhelming the API)
local function sendBrightness(level)
    local now = hs.timer.secondsSinceEpoch()

    -- Throttle: only send every 50ms max
    if now - throttleTime < 0.05 then
        return
    end
    throttleTime = now

    -- Don't send if value hasn't changed
    local roundedLevel = math.floor(level)
    if roundedLevel == lastSentBrightness then
        return
    end
    lastSentBrightness = roundedLevel

    local url = string.format("http://%s:9123/elgato/lights", config.ip)
    local payload = hs.json.encode({
        numberOfLights = 1,
        lights = {{
            on = 1,
            brightness = roundedLevel
        }}
    })

    hs.http.doAsyncRequest(url, "PUT", payload, {["Content-Type"] = "application/json"}, function(status, body, headers)
        -- Silent - animation handles feedback
    end)
end

-- Animate brightness smoothly to target
local function animateToTarget()
    if animationTimer then
        animationTimer:stop()
        animationTimer = nil
    end

    local startBrightness = currentBrightness
    local endBrightness = targetBrightness

    -- If already at target, just send once
    if math.abs(startBrightness - endBrightness) < 1 then
        sendBrightness(endBrightness)
        currentBrightness = endBrightness
        hs.printf("[Elgato] Brightness: %d%%", math.floor(endBrightness))
        return
    end

    local duration = 0.15  -- 150ms animation
    local fps = 30
    local interval = 1 / fps
    local steps = math.floor(duration / interval)
    local currentStep = 0

    animationTimer = hs.timer.doEvery(interval, function()
        currentStep = currentStep + 1
        local progress = math.min(1, currentStep / steps)
        local easedProgress = easeOutCubic(progress)

        currentBrightness = startBrightness + (endBrightness - startBrightness) * easedProgress
        sendBrightness(currentBrightness)

        if currentStep >= steps then
            animationTimer:stop()
            animationTimer = nil
            currentBrightness = endBrightness
            hs.printf("[Elgato] Brightness: %d%%", math.floor(endBrightness))
        end
    end)
end

-- Set target brightness (called by dial)
local function setBrightness(level)
    level = math.max(config.min, math.min(config.max, level))
    targetBrightness = level
    animateToTarget()
end

-- Increase brightness
function M.up()
    setBrightness(targetBrightness + config.step)
end

-- Decrease brightness
function M.down()
    setBrightness(targetBrightness - config.step)
end

-- Set to specific level
function M.set(level)
    setBrightness(level)
end

-- Toggle on/off
function M.toggle()
    local url = string.format("http://%s:9123/elgato/lights", config.ip)

    hs.http.asyncGet(url, nil, function(status, body, headers)
        if status == 200 and body then
            local data = hs.json.decode(body)
            if data and data.lights and data.lights[1] then
                local isOn = data.lights[1].on == 1
                local payload = hs.json.encode({
                    numberOfLights = 1,
                    lights = {{ on = isOn and 0 or 1 }}
                })
                hs.http.doAsyncRequest(url, "PUT", payload, {["Content-Type"] = "application/json"}, function(s, b, h)
                    hs.printf("[Elgato] Toggled %s", isOn and "off" or "on")
                end)
            end
        end
    end)
end

-- Show current brightness notification
function M.showStatus()
    hs.alert.show(string.format("Elgato: %d%%", math.floor(currentBrightness)), 1)
end

-- Color temperature presets (Elgato uses 143-344, lower = warm, higher = cool)
-- 143 = 7000K (warmest), 344 = 2900K (coolest)
local colorPresets = {
    morning = { temp = 270, name = "Morning (Cool)" },   -- ~4000K blueish
    evening = { temp = 170, name = "Evening (Warm)" },   -- ~6000K warm/orange
}
local currentPreset = "morning"

function M.setColorTemp(temp)
    local url = string.format("http://%s:9123/elgato/lights", config.ip)
    local payload = hs.json.encode({
        numberOfLights = 1,
        lights = {{
            temperature = temp
        }}
    })

    hs.http.doAsyncRequest(url, "PUT", payload, {["Content-Type"] = "application/json"}, function(status, body, headers)
        if status == 200 then
            hs.printf("[Elgato] Temperature set to %d", temp)
        end
    end)
end

function M.toggleColorPreset()
    if currentPreset == "morning" then
        currentPreset = "evening"
    else
        currentPreset = "morning"
    end

    local preset = colorPresets[currentPreset]
    M.setColorTemp(preset.temp)
    hs.alert.show(preset.name, 1)
    hs.printf("[Elgato] %s", preset.name)
end

function M.morning()
    currentPreset = "morning"
    local preset = colorPresets.morning
    M.setColorTemp(preset.temp)
    hs.alert.show(preset.name, 1)
end

function M.evening()
    currentPreset = "evening"
    local preset = colorPresets.evening
    M.setColorTemp(preset.temp)
    hs.alert.show(preset.name, 1)
end

return M
