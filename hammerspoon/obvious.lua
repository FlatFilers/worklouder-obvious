-- Obvious Web App Integration
-- Keyboard shortcuts for the Obvious productivity app

local M = {}

-- State
local isActive = false
local windowFilter = nil

-- Obvious app detection patterns
local appPatterns = {
    "Obvious",           -- ToDesktop app (future)
    "obvious.so",        -- Web app URL
    "app.obvious.so",    -- Web app URL
}

-- Check if a window title matches Obvious
local function isObviousWindow(window)
    if not window then return false end
    local title = window:title() or ""
    local app = window:application()
    local appName = app and app:name() or ""

    -- Check for ToDesktop app
    if appName:find("Obvious") then
        return true
    end

    -- Check window title for web app
    for _, pattern in ipairs(appPatterns) do
        if title:find(pattern) then
            return true
        end
    end

    return false
end

-- Send keystroke to the system
local function sendKey(mods, key)
    hs.eventtap.keyStroke(mods, key, 0)
end

--------------------------------------------------------------------------------
-- Obvious Actions
--------------------------------------------------------------------------------

-- Navigation
function M.openSearch()
    sendKey({"cmd"}, "k")
    hs.printf("[Obvious] Open search (Cmd+K)")
end

function M.newProject()
    sendKey({"cmd"}, "n")
    hs.printf("[Obvious] New project (Cmd+N)")
end

function M.toggleSidebar()
    sendKey({"cmd"}, "b")
    hs.printf("[Obvious] Toggle sidebar (Cmd+B)")
end

function M.goBack()
    sendKey({}, "escape")
    hs.printf("[Obvious] Go back (Escape)")
end

function M.quickNote()
    sendKey({"cmd", "alt"}, "n")
    hs.printf("[Obvious] Quick note (Cmd+Option+N)")
end

-- Quick navigation (Ctrl+1-8)
function M.goHome()      sendKey({"ctrl"}, "1") end
function M.goProjects()  sendKey({"ctrl"}, "2") end
function M.goTemplates() sendKey({"ctrl"}, "3") end
function M.goShortcuts() sendKey({"ctrl"}, "4") end
function M.goSkills()    sendKey({"ctrl"}, "5") end
function M.goTasks()     sendKey({"ctrl"}, "6") end
function M.goLibrary()   sendKey({"ctrl"}, "7") end
function M.goSettings()  sendKey({"ctrl"}, "8") end

-- Workspace/Project switching
function M.switchWorkspace() sendKey({"ctrl"}, "w") end
function M.jumpToProject()   sendKey({"ctrl"}, "j") end
function M.goToMenu()        sendKey({"ctrl"}, "g") end

-- Thread management (project-scoped shortcuts)
function M.newThread()
    sendKey({"ctrl"}, "t")
    hs.printf("[Obvious] New thread (Ctrl+T)")
end

function M.prevThread()
    sendKey({"ctrl"}, "[")
    hs.printf("[Obvious] Previous thread (Ctrl+[)")
end

function M.nextThread()
    sendKey({"ctrl"}, "]")
    hs.printf("[Obvious] Next thread (Ctrl+])")
end

-- Split view and panels
function M.toggleSplitView()
    sendKey({"ctrl"}, "\\")
    hs.printf("[Obvious] Toggle split view (Ctrl+\\)")
end

function M.toggleChatSidebar()
    sendKey({"ctrl"}, "b")
    hs.printf("[Obvious] Toggle chat sidebar (Ctrl+B)")
end

-- Edit actions
function M.undo() sendKey({"cmd"}, "z") end
function M.redo() sendKey({"cmd", "shift"}, "z") end

-- Font size (for dial)
function M.fontSizeUp()
    sendKey({"cmd", "shift"}, "=")
    hs.printf("[Obvious] Font size up")
end

function M.fontSizeDown()
    sendKey({"cmd", "shift"}, "-")
    hs.printf("[Obvious] Font size down")
end

-- Z-index / layer control (for dial)
function M.layerForward()
    sendKey({"cmd"}, "]")
    hs.printf("[Obvious] Layer forward")
end

function M.layerBackward()
    sendKey({"cmd"}, "[")
    hs.printf("[Obvious] Layer backward")
end

function M.layerToFront()
    sendKey({"cmd", "shift"}, "]")
    hs.printf("[Obvious] Layer to front")
end

function M.layerToBack()
    sendKey({"cmd", "shift"}, "[")
    hs.printf("[Obvious] Layer to back")
end

-- Search result navigation (for dial)
function M.nextResult()
    sendKey({"cmd"}, "g")
end

function M.prevResult()
    sendKey({"cmd", "shift"}, "g")
end

-- Arrow navigation (for joystick)
function M.navUp()    sendKey({}, "up") end
function M.navDown()  sendKey({}, "down") end
function M.navLeft()  sendKey({}, "left") end
function M.navRight() sendKey({}, "right") end

-- Calendar navigation
function M.prevMonth() sendKey({"shift"}, "left") end
function M.nextMonth() sendKey({"shift"}, "right") end

-- Theme toggle
function M.toggleTheme()
    sendKey({"ctrl", "shift"}, "d")
    hs.printf("[Obvious] Toggle theme")
end

--------------------------------------------------------------------------------
-- Window Detection
--------------------------------------------------------------------------------

function M.isActive()
    return isActive
end

function M.checkActive()
    local win = hs.window.focusedWindow()
    local wasActive = isActive
    isActive = isObviousWindow(win)

    if isActive and not wasActive then
        hs.printf("[Obvious] Activated")
        hs.alert.show("🎯 Obvious Mode", 0.5)
    elseif not isActive and wasActive then
        hs.printf("[Obvious] Deactivated")
    end

    return isActive
end

function M.init()
    -- Set up window focus watcher
    windowFilter = hs.window.filter.new()
    windowFilter:subscribe(hs.window.filter.windowFocused, function(window)
        M.checkActive()
    end)

    -- Check initial state
    M.checkActive()

    hs.printf("[Obvious] Module loaded - watching for Obvious app")
end

return M
