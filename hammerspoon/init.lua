-- Bangarang - WorkLouder Creator Micro 2 Studio Controller
-- https://github.com/rock/bangarang

-- Enable IPC for CLI access
require("hs.ipc")

-- Load configuration
local config = require("config")

-- Load modules
local elgato = require("elgato")
local insta360 = require("insta360")
local obvious = require("obvious")

-- Initialize modules
elgato.init(config)
insta360.init(config)
obvious.init()

hs.printf("=== Bangarang loaded ===")

--------------------------------------------------------------------------------
-- Key Bindings
--------------------------------------------------------------------------------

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

-- Color temperature toggle: morning (cool) ↔ evening (warm) (F20)
hs.hotkey.bind({}, "F20", function()
    elgato.toggleColorPreset()
end)

--------------------------------------------------------------------------------
-- Joystick: Continuous movement while held
-- Press starts movement, release stops it
--------------------------------------------------------------------------------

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

--------------------------------------------------------------------------------
-- Test binding - Ctrl+Shift+Alt+T for quick test
--------------------------------------------------------------------------------
hs.hotkey.bind({"ctrl", "shift", "alt"}, "T", function()
    hs.alert.show("Testing pan right", 1)
    insta360.panRight()
end)

--------------------------------------------------------------------------------
-- Obvious Layer (Layer 2 in WorkLouder Input)
-- Map these F-keys to your Obvious layer keys
--------------------------------------------------------------------------------

-- Row 1: Core actions
hs.hotkey.bind({}, "F13", obvious.openSearch)      -- Cmd+K search
hs.hotkey.bind({}, "F14", obvious.newProject)      -- Cmd+N new project
hs.hotkey.bind({}, "F15", obvious.toggleSidebar)   -- Cmd+B sidebar
hs.hotkey.bind({}, "F16", obvious.goBack)          -- Escape

-- Row 2: Quick navigation
hs.hotkey.bind({"shift"}, "F13", obvious.goHome)       -- Ctrl+1
hs.hotkey.bind({"shift"}, "F14", obvious.goProjects)   -- Ctrl+2
hs.hotkey.bind({"shift"}, "F15", obvious.goTasks)      -- Ctrl+6
hs.hotkey.bind({"shift"}, "F16", obvious.goLibrary)    -- Ctrl+7

-- Row 3: Workspace actions
hs.hotkey.bind({"ctrl"}, "F13", obvious.switchWorkspace)  -- Ctrl+W
hs.hotkey.bind({"ctrl"}, "F14", obvious.jumpToProject)    -- Ctrl+J
hs.hotkey.bind({"ctrl"}, "F15", obvious.quickNote)        -- Cmd+Opt+N
hs.hotkey.bind({"ctrl"}, "F16", obvious.toggleTheme)      -- Ctrl+Shift+D

-- Row 4: Thread & split view (Alt modifier)
hs.hotkey.bind({"alt"}, "F13", obvious.newThread)         -- Ctrl+T new thread
hs.hotkey.bind({"alt"}, "F14", obvious.toggleSplitView)   -- Ctrl+\ split view
hs.hotkey.bind({"alt"}, "F15", obvious.prevThread)        -- Ctrl+[ prev thread
hs.hotkey.bind({"alt"}, "F16", obvious.nextThread)        -- Ctrl+] next thread

-- Dial for Obvious: Font size (or remap to layer z-index)
hs.hotkey.bind({}, "F21", obvious.fontSizeUp)
hs.hotkey.bind({}, "F22", obvious.fontSizeDown)

-- Joystick for Obvious: Arrow navigation
hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Up", obvious.navUp)
hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Down", obvious.navDown)
hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Left", obvious.navLeft)
hs.hotkey.bind({"ctrl", "shift", "cmd"}, "Right", obvious.navRight)

-- Undo/Redo (useful everywhere)
hs.hotkey.bind({}, "F23", obvious.undo)
hs.hotkey.bind({}, "F24", obvious.redo)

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
