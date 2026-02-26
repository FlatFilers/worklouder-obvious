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
-- Global (Always Active)
--------------------------------------------------------------------------------

function M.openSearch()
    sendKey({"cmd"}, "k")
    hs.printf("[Obvious] Open search (Cmd+K)")
end

function M.newProject()
    sendKey({"cmd"}, "n")
    hs.printf("[Obvious] New project (Cmd+N)")
end

function M.goProjects()
    sendKey({"cmd"}, "p")
    hs.printf("[Obvious] Navigate to Projects (Cmd+P)")
end

function M.goLibrary()
    sendKey({"cmd"}, "l")
    hs.printf("[Obvious] Navigate to Library (Cmd+L)")
end

function M.toggleSidebar()
    sendKey({"cmd"}, "b")
    hs.printf("[Obvious] Toggle sidebar (Cmd+B)")
end

function M.quickNote()
    sendKey({"cmd", "alt"}, "n")
    hs.printf("[Obvious] Quick note (Cmd+Option+N)")
end

function M.toggleAssistant()
    sendKey({"cmd", "shift"}, "a")
    hs.printf("[Obvious] Toggle assistant sidebar (Cmd+Shift+A)")
end

function M.openSettings()
    sendKey({"ctrl"}, ",")
    hs.printf("[Obvious] Open settings (Ctrl+,)")
end

function M.toggleTheme()
    sendKey({"ctrl", "shift"}, "d")
    hs.printf("[Obvious] Toggle theme (Ctrl+Shift+D)")
end

function M.copyWorkspaceId()
    sendKey({"ctrl", "shift"}, "i")
    hs.printf("[Obvious] Copy workspace ID (Ctrl+Shift+I)")
end

function M.toggleDebugModal()
    sendKey({"cmd", "shift"}, "m")
    hs.printf("[Obvious] Toggle Mirror debug modal (Cmd+Shift+M)")
end

function M.toggleDebugMode()
    sendKey({"ctrl", "shift", "alt"}, "d")
    hs.printf("[Obvious] Toggle debug mode (Ctrl+Shift+Option+D)")
end

function M.goBack()
    sendKey({}, "escape")
    hs.printf("[Obvious] Close/go back (Escape)")
end

function M.focusSidebarSearch()
    sendKey({}, "/")
    hs.printf("[Obvious] Focus sidebar search (/)")
end

--------------------------------------------------------------------------------
-- Command Palette (Cmd+K overlay)
--------------------------------------------------------------------------------

function M.switchWorkspace() sendKey({"ctrl"}, "w") end
function M.jumpToProject()  sendKey({"ctrl"}, "j") end
function M.goToMenu()       sendKey({"ctrl"}, "g") end
function M.switchThreads()  sendKey({"ctrl"}, "t") end
function M.goToSettings()   sendKey({"ctrl"}, "s") end

-- Quick navigation (Ctrl+1-8, within command palette)
function M.goHome()      sendKey({"ctrl"}, "1") end
function M.goTemplates() sendKey({"ctrl"}, "3") end
function M.goShortcuts() sendKey({"ctrl"}, "4") end
function M.goSkills()    sendKey({"ctrl"}, "5") end
function M.goTasks()     sendKey({"ctrl"}, "6") end

--------------------------------------------------------------------------------
-- Project Page: Threads
--------------------------------------------------------------------------------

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

function M.archiveThread()
    sendKey({"ctrl"}, "d")
    hs.printf("[Obvious] Archive thread (Ctrl+D)")
end

--------------------------------------------------------------------------------
-- Project Page: Layout
--------------------------------------------------------------------------------

function M.toggleSplitView()
    sendKey({"ctrl"}, "\\")
    hs.printf("[Obvious] Toggle split view (Ctrl+\\)")
end

function M.toggleChatSidebar()
    sendKey({"ctrl"}, "b")
    hs.printf("[Obvious] Toggle chat sidebar (Ctrl+B)")
end

function M.toggleChatFocus()
    sendKey({"ctrl"}, "e")
    hs.printf("[Obvious] Toggle chat focus mode (Ctrl+E)")
end

function M.toggleGridView()
    sendKey({"ctrl"}, "g")
    hs.printf("[Obvious] Toggle grid/list view (Ctrl+G)")
end

function M.toggleHiddenFolders()
    sendKey({"ctrl"}, "h")
    hs.printf("[Obvious] Toggle hidden folders (Ctrl+H)")
end

--------------------------------------------------------------------------------
-- Project Page: Chat Input
--------------------------------------------------------------------------------

function M.focusChatInput()
    sendKey({"ctrl"}, "/")
    hs.printf("[Obvious] Focus chat input (Ctrl+/)")
end

function M.focusChatMention()
    sendKey({"ctrl", "shift"}, "m")
    hs.printf("[Obvious] Focus chat + @mention (Ctrl+Shift+M)")
end

function M.focusChatCommand()
    sendKey({"ctrl", "shift"}, "/")
    hs.printf("[Obvious] Focus chat + /command (Ctrl+Shift+/)")
end

--------------------------------------------------------------------------------
-- Project Page: Agent Mode
--------------------------------------------------------------------------------

function M.prevAgentMode()
    sendKey({"ctrl", "shift"}, "[")
    hs.printf("[Obvious] Previous agent mode (Ctrl+Shift+[)")
end

function M.nextAgentMode()
    sendKey({"ctrl", "shift"}, "]")
    hs.printf("[Obvious] Next agent mode (Ctrl+Shift+])")
end

--------------------------------------------------------------------------------
-- Project Page: Sidebar Panels
--------------------------------------------------------------------------------

function M.toggleCommentsPanel()
    sendKey({"ctrl", "shift"}, "c")
    hs.printf("[Obvious] Toggle comments panel (Ctrl+Shift+C)")
end

function M.toggleTasksPanel()
    sendKey({"ctrl", "shift"}, "k")
    hs.printf("[Obvious] Toggle tasks panel (Ctrl+Shift+K)")
end

function M.toggleFilesPanel()
    sendKey({"ctrl", "shift"}, "f")
    hs.printf("[Obvious] Toggle files panel (Ctrl+Shift+F)")
end

function M.toggleContextPanel()
    sendKey({"ctrl", "shift"}, "x")
    hs.printf("[Obvious] Toggle context panel (Ctrl+Shift+X)")
end

function M.toggleActivityPanel()
    sendKey({"ctrl", "shift"}, "a")
    hs.printf("[Obvious] Toggle activity panel (Ctrl+Shift+A)")
end

function M.cycleSidebarPanel()
    sendKey({"ctrl", "shift"}, "tab")
    hs.printf("[Obvious] Cycle sidebar panel (Ctrl+Shift+Tab)")
end

--------------------------------------------------------------------------------
-- Project Page: Actions
--------------------------------------------------------------------------------

function M.newArtifact()
    sendKey({"ctrl", "shift"}, "n")
    hs.printf("[Obvious] New artifact (Ctrl+Shift+N)")
end

function M.newFolder()
    sendKey({"ctrl", "shift"}, "o")
    hs.printf("[Obvious] New folder (Ctrl+Shift+O)")
end

function M.tidyUp()
    sendKey({"cmd", "shift"}, "o")
    hs.printf("[Obvious] Tidy up project (Cmd+Shift+O)")
end

--------------------------------------------------------------------------------
-- Document / Editor
--------------------------------------------------------------------------------

function M.fontSizeUp()
    sendKey({"cmd", "shift"}, "=")
    hs.printf("[Obvious] Font size up (Cmd+Shift+=)")
end

function M.fontSizeDown()
    sendKey({"cmd", "shift"}, "-")
    hs.printf("[Obvious] Font size down (Cmd+Shift+-)")
end

function M.nextResult()
    sendKey({"cmd"}, "g")
end

function M.prevResult()
    sendKey({"cmd", "shift"}, "g")
end

--------------------------------------------------------------------------------
-- Chat / Prompt Input
--------------------------------------------------------------------------------

function M.enhancePrompt()
    sendKey({"cmd"}, "e")
    hs.printf("[Obvious] Enhance prompt (Cmd+E)")
end

--------------------------------------------------------------------------------
-- Workbook / Slide Grid: Edit actions
--------------------------------------------------------------------------------

function M.undo() sendKey({"cmd"}, "z") end
function M.redo() sendKey({"cmd", "shift"}, "z") end

-- Slide Grid: Z-index / layer control (for dial)
function M.layerForward()
    sendKey({"cmd"}, "]")
    hs.printf("[Obvious] Layer forward (Cmd+])")
end

function M.layerBackward()
    sendKey({"cmd"}, "[")
    hs.printf("[Obvious] Layer backward (Cmd+[)")
end

function M.layerToFront()
    sendKey({"cmd", "shift"}, "]")
    hs.printf("[Obvious] Layer to front (Cmd+Shift+])")
end

function M.layerToBack()
    sendKey({"cmd", "shift"}, "[")
    hs.printf("[Obvious] Layer to back (Cmd+Shift+[)")
end

--------------------------------------------------------------------------------
-- Navigation (Arrow keys - for joystick/calendar)
--------------------------------------------------------------------------------

function M.navUp()    sendKey({}, "up") end
function M.navDown()  sendKey({}, "down") end
function M.navLeft()  sendKey({}, "left") end
function M.navRight() sendKey({}, "right") end

-- Calendar
function M.prevMonth() sendKey({"shift"}, "left") end
function M.nextMonth() sendKey({"shift"}, "right") end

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
        hs.alert.show("Obvious Mode", 0.5)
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
