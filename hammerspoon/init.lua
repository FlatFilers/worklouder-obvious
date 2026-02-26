-- Bangarang - WorkLouder Creator Micro 2 Studio Controller
-- https://github.com/rock/bangarang

-- Enable IPC for CLI access
require("hs.ipc")

-- Load configuration
local config = require("config")

-- Load and initialize enabled modules
local elgato = config.elgato_enabled and require("elgato") or nil
local insta360 = config.insta360_enabled and require("insta360") or nil
local obvious = config.obvious_enabled and require("obvious") or nil
local zoom = config.zoom_enabled and require("zoom") or nil

if elgato then elgato.init(config) end
if insta360 then insta360.init(config) end
if obvious then obvious.init() end
if zoom then zoom.init() end

hs.printf("=== Bangarang loaded ===")
hs.printf("  Elgato:   %s", config.elgato_enabled and "enabled" or "disabled")
hs.printf("  Insta360: %s", config.insta360_enabled and "enabled" or "disabled")
hs.printf("  Obvious:  %s", config.obvious_enabled and "enabled" or "disabled")
hs.printf("  Zoom:     %s", config.zoom_enabled and "enabled" or "disabled")

--------------------------------------------------------------------------------
-- Elgato Key Light (Layer 1 - Studio)
--------------------------------------------------------------------------------

if elgato then
    -- Dial: Elgato brightness (F17/F18)
    hs.hotkey.bind({}, "F17", function()
        elgato.up()
    end)
    hs.hotkey.bind({}, "F18", function()
        elgato.down()
    end)

    -- Dial press: Toggle light on/off (F19)
    hs.hotkey.bind({}, "F19", function()
        elgato.toggle()
    end)

    -- Color temperature toggle: morning (cool) / evening (warm) (F20)
    hs.hotkey.bind({}, "F20", function()
        elgato.toggleColorPreset()
    end)
end

--------------------------------------------------------------------------------
-- Insta360 Link Camera (Layer 1 - Studio)
-- Joystick: Continuous movement while held
--------------------------------------------------------------------------------

if insta360 then
    -- Tilt Up
    hs.hotkey.new({"ctrl", "shift", "alt"}, "Up",
        function() insta360.startTiltUp() end,    -- pressed
        function() insta360.stopTilt() end        -- released
    ):enable()

    -- Tilt Down
    hs.hotkey.new({"ctrl", "shift", "alt"}, "Down",
        function() insta360.startTiltDown() end,
        function() insta360.stopTilt() end
    ):enable()

    -- Pan Left
    hs.hotkey.new({"ctrl", "shift", "alt"}, "Left",
        function() insta360.startPanLeft() end,
        function() insta360.stopPan() end
    ):enable()

    -- Pan Right
    hs.hotkey.new({"ctrl", "shift", "alt"}, "Right",
        function() insta360.startPanRight() end,
        function() insta360.stopPan() end
    ):enable()

    -- Center camera
    hs.hotkey.bind({"ctrl", "shift", "alt"}, "C", function()
        insta360.center()
    end)
end

--------------------------------------------------------------------------------
-- Obvious Layer (Layer 2 in WorkLouder Input)
-- Map these F-keys to your Obvious layer keys
--------------------------------------------------------------------------------

if obvious then
    -- Row 1: Core actions (no modifier)
    hs.hotkey.bind({}, "F13", obvious.openSearch)      -- Cmd+K search
    hs.hotkey.bind({}, "F14", obvious.newProject)      -- Cmd+N new project
    hs.hotkey.bind({}, "F15", obvious.toggleSidebar)   -- Cmd+B sidebar
    hs.hotkey.bind({}, "F16", obvious.goBack)          -- Escape

    -- Row 2: Quick navigation (Shift modifier)
    hs.hotkey.bind({"shift"}, "F13", obvious.goHome)       -- Ctrl+1 home
    hs.hotkey.bind({"shift"}, "F14", obvious.goProjects)   -- Cmd+P projects
    hs.hotkey.bind({"shift"}, "F15", obvious.goTasks)      -- Ctrl+6 tasks
    hs.hotkey.bind({"shift"}, "F16", obvious.goLibrary)    -- Cmd+L library

    -- Row 3: Workspace & project actions (Ctrl modifier)
    hs.hotkey.bind({"ctrl"}, "F13", obvious.switchWorkspace)   -- Ctrl+W
    hs.hotkey.bind({"ctrl"}, "F14", obvious.jumpToProject)     -- Ctrl+J
    hs.hotkey.bind({"ctrl"}, "F15", obvious.quickNote)         -- Cmd+Opt+N
    hs.hotkey.bind({"ctrl"}, "F16", obvious.toggleAssistant)   -- Cmd+Shift+A

    -- Row 4: Thread & project page (Alt modifier)
    hs.hotkey.bind({"alt"}, "F13", obvious.newThread)          -- Ctrl+T new thread
    hs.hotkey.bind({"alt"}, "F14", obvious.toggleSplitView)    -- Ctrl+\ split view
    hs.hotkey.bind({"alt"}, "F15", obvious.prevThread)         -- Ctrl+[ prev thread
    hs.hotkey.bind({"alt"}, "F16", obvious.nextThread)         -- Ctrl+] next thread

    -- Dial for Obvious: Font size
    hs.hotkey.bind({}, "F21", obvious.fontSizeUp)
    hs.hotkey.bind({}, "F22", obvious.fontSizeDown)

    -- Joystick for Obvious: Arrow navigation
    hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Up", obvious.navUp)
    hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Down", obvious.navDown)
    hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Left", obvious.navLeft)
    hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Right", obvious.navRight)

    -- Undo/Redo (useful everywhere)
    -- hs.hotkey.bind({}, "F23", obvious.undo)
    -- hs.hotkey.bind({}, "F24", obvious.redo)
end

--------------------------------------------------------------------------------
-- Zoom Layer (Layer 3 in WorkLouder Input)
-- Map these F-keys to your Zoom layer keys
-- Row 1: Cmd+Shift modifier, Row 2: Cmd+Shift+Alt modifier
--------------------------------------------------------------------------------

if zoom then
    -- Row 1: Core meeting controls (Cmd+Shift modifier)
    hs.hotkey.bind({"cmd", "shift"}, "F13", zoom.toggleMute)        -- Mute/unmute
    hs.hotkey.bind({"cmd", "shift"}, "F14", zoom.pushToTalk)        -- Push to talk
    hs.hotkey.bind({"cmd", "shift"}, "F15", zoom.toggleVideo)       -- Start/stop video
    hs.hotkey.bind({"cmd", "shift"}, "F16", zoom.toggleChat)        -- Toggle chat

    -- Row 2: Sharing & meeting control (Cmd+Shift+Alt modifier)
    hs.hotkey.bind({"cmd", "shift", "alt"}, "F13", zoom.shareScreen)       -- Share screen
    hs.hotkey.bind({"cmd", "shift", "alt"}, "F14", zoom.pauseShareScreen)  -- Pause share
    hs.hotkey.bind({"cmd", "shift", "alt"}, "F15", zoom.endMeeting)        -- End meeting
end

--------------------------------------------------------------------------------
-- Auto-reload config on file changes
--------------------------------------------------------------------------------

local function reloadConfig(files)
    local doReload = false
    for _, file in pairs(files) do
        if file:sub(-4) == ".lua" then
            doReload = true
        end
    end
    if doReload then
        hs.reload()
    end
end

local configWatcher = hs.pathwatcher.new(os.getenv("HOME") .. "/.hammerspoon/", reloadConfig)
configWatcher:start()

hs.printf("Watching for config changes...")
hs.alert.show("Bangarang loaded", 1)
