-- Zoom Video Conferencing Control Module
-- Keyboard shortcuts for the Zoom desktop app (macOS)
-- Reference: https://support.zoom.us/hc/en-us/articles/205683899

local M = {}

-- State
local isActive = false
local windowFilter = nil

-- Zoom app detection
local function isZoomWindow(window)
    if not window then return false end
    local app = window:application()
    local appName = app and app:name() or ""
    return appName:find("zoom.us") ~= nil
end

-- Send keystroke to the system
local function sendKey(mods, key)
    hs.eventtap.keyStroke(mods, key, 0)
end

--------------------------------------------------------------------------------
-- Meeting: Audio & Video
--------------------------------------------------------------------------------

function M.toggleMute()
    sendKey({"cmd", "shift"}, "a")
    hs.printf("[Zoom] Toggle mute (Cmd+Shift+A)")
end

function M.pushToTalk()
    -- Note: this is a hold-to-talk shortcut (Space when muted)
    -- Hammerspoon bind needs pressedFn/releasedFn for hold behavior
    sendKey({}, "space")
    hs.printf("[Zoom] Push to talk (Space)")
end

function M.toggleVideo()
    sendKey({"cmd", "shift"}, "v")
    hs.printf("[Zoom] Toggle video (Cmd+Shift+V)")
end

function M.toggleOriginalSound()
    sendKey({"cmd", "shift"}, "o")
    hs.printf("[Zoom] Toggle original sound (Cmd+Shift+O)")
end

--------------------------------------------------------------------------------
-- Meeting: Screen Sharing
--------------------------------------------------------------------------------

function M.shareScreen()
    sendKey({"cmd", "shift"}, "s")
    hs.printf("[Zoom] Share screen (Cmd+Shift+S)")
end

function M.pauseShareScreen()
    sendKey({"cmd", "shift"}, "t")
    hs.printf("[Zoom] Pause screen share (Cmd+Shift+T)")
end

--------------------------------------------------------------------------------
-- Meeting: Recording
--------------------------------------------------------------------------------

function M.toggleRecording()
    sendKey({"cmd", "shift"}, "r")
    hs.printf("[Zoom] Toggle recording (Cmd+Shift+R)")
end

function M.toggleCloudRecording()
    sendKey({"cmd", "shift"}, "c")
    hs.printf("[Zoom] Toggle cloud recording (Cmd+Shift+C)")
end

--------------------------------------------------------------------------------
-- Meeting: Panels & Windows
--------------------------------------------------------------------------------

function M.toggleChat()
    sendKey({"cmd", "shift"}, "h")
    hs.printf("[Zoom] Toggle chat (Cmd+Shift+H)")
end

function M.toggleParticipants()
    sendKey({"cmd"}, "u")
    hs.printf("[Zoom] Toggle participants (Cmd+U)")
end

function M.toggleInvite()
    sendKey({"cmd"}, "i")
    hs.printf("[Zoom] Open invite dialog (Cmd+I)")
end

function M.toggleMeetingInfo()
    sendKey({"cmd"}, "i")
    hs.printf("[Zoom] Toggle meeting info (Cmd+I)")
end

--------------------------------------------------------------------------------
-- Meeting: View & Layout
--------------------------------------------------------------------------------

function M.switchToSpeakerView()
    sendKey({"cmd", "shift"}, "w")
    hs.printf("[Zoom] Switch to speaker view (Cmd+Shift+W)")
end

function M.switchToGalleryView()
    sendKey({"cmd", "shift"}, "w")
    hs.printf("[Zoom] Switch view (Cmd+Shift+W)")
end

function M.toggleFullscreen()
    sendKey({"cmd", "shift"}, "f")
    hs.printf("[Zoom] Toggle fullscreen (Cmd+Shift+F)")
end

function M.toggleMinimalView()
    sendKey({"cmd", "shift"}, "m")
    hs.printf("[Zoom] Toggle minimal view (Cmd+Shift+M)")
end

function M.toggleFloatingMeetingControls()
    sendKey({"ctrl", "alt", "cmd"}, "h")
    hs.printf("[Zoom] Toggle floating meeting controls (Ctrl+Option+Cmd+H)")
end

function M.showHideHeader()
    sendKey({"cmd", "shift"}, "h")
    hs.printf("[Zoom] Show/hide header (Cmd+Shift+H)")
end

function M.toggleSideBySideMode()
    sendKey({"cmd", "shift"}, "d")
    hs.printf("[Zoom] Toggle side-by-side mode (Cmd+Shift+D)")
end

function M.pinVideoNext()
    sendKey({"cmd", "shift"}, "n")
    hs.printf("[Zoom] Pin next video (Cmd+Shift+N)")
end

function M.pinVideoPrev()
    sendKey({"cmd", "shift"}, "p")
    hs.printf("[Zoom] Pin previous video (Cmd+Shift+P)")
end

--------------------------------------------------------------------------------
-- Meeting: Participants & Reactions
--------------------------------------------------------------------------------

function M.raiseHand()
    sendKey({"alt"}, "y")
    hs.printf("[Zoom] Raise/lower hand (Option+Y)")
end

function M.muteAllExceptHost()
    sendKey({"cmd", "ctrl"}, "m")
    hs.printf("[Zoom] Mute all except host (Cmd+Ctrl+M)")
end

function M.unmuteAll()
    sendKey({"cmd", "ctrl"}, "u")
    hs.printf("[Zoom] Unmute all (Cmd+Ctrl+U)")
end

--------------------------------------------------------------------------------
-- Meeting: Join & Leave
--------------------------------------------------------------------------------

function M.joinMeeting()
    sendKey({"cmd"}, "j")
    hs.printf("[Zoom] Join meeting (Cmd+J)")
end

function M.leaveMeeting()
    sendKey({"cmd"}, "w")
    hs.printf("[Zoom] Leave meeting (Cmd+W)")
end

function M.endMeeting()
    sendKey({"cmd"}, "q")
    hs.printf("[Zoom] End meeting (Cmd+Q)")
end

--------------------------------------------------------------------------------
-- Meeting: Focus & Accessibility
--------------------------------------------------------------------------------

function M.switchFocusToMeetingControls()
    sendKey({"ctrl"}, "\\")
    hs.printf("[Zoom] Focus meeting controls (Ctrl+\\)")
end

function M.readActiveSpeaker()
    sendKey({"cmd"}, "2")
    hs.printf("[Zoom] Read active speaker name (Cmd+2)")
end

function M.toggleScreenReaderAlerts()
    sendKey({"ctrl", "alt"}, "s")
    hs.printf("[Zoom] Toggle screen reader alerts (Ctrl+Option+S)")
end

--------------------------------------------------------------------------------
-- Meeting: Navigation
--------------------------------------------------------------------------------

function M.prevVideoPage()
    sendKey({}, "pageup")
    hs.printf("[Zoom] Previous video page (PageUp)")
end

function M.nextVideoPage()
    sendKey({}, "pagedown")
    hs.printf("[Zoom] Next video page (PageDown)")
end

--------------------------------------------------------------------------------
-- Chat Window
--------------------------------------------------------------------------------

function M.chatScreenshot()
    sendKey({"cmd", "shift"}, "a")
    hs.printf("[Zoom] Chat screenshot (Cmd+Shift+A)")
end

function M.chatToggleEmoji()
    sendKey({"cmd", "shift"}, "e")
    hs.printf("[Zoom] Toggle emoji picker (Cmd+Shift+E)")
end

function M.chatJumpToUnread()
    sendKey({"cmd"}, "j")
    hs.printf("[Zoom] Jump to unread in chat (Cmd+J)")
end

function M.chatSearch()
    sendKey({"cmd"}, "f")
    hs.printf("[Zoom] Search chat (Cmd+F)")
end

function M.chatNewMessage()
    sendKey({"cmd"}, "n")
    hs.printf("[Zoom] New chat message (Cmd+N)")
end

function M.chatMentionAll()
    sendKey({"cmd", "shift"}, "a")
    hs.printf("[Zoom] Mention @all in chat (Cmd+Shift+A)")
end

function M.chatToggleThread()
    sendKey({"cmd"}, "t")
    hs.printf("[Zoom] Toggle thread view (Cmd+T)")
end

function M.chatQuoteReply()
    sendKey({"cmd", "shift"}, "q")
    hs.printf("[Zoom] Quote reply in chat (Cmd+Shift+Q)")
end

function M.chatCloseCurrentPanel()
    sendKey({"cmd"}, "w")
    hs.printf("[Zoom] Close current chat panel (Cmd+W)")
end

--------------------------------------------------------------------------------
-- General / Navigation
--------------------------------------------------------------------------------

function M.toggleMeetingToolbar()
    sendKey({"ctrl", "cmd"}, "t")
    hs.printf("[Zoom] Toggle always-show meeting toolbar (Ctrl+Cmd+T)")
end

function M.openSettings()
    sendKey({"cmd"}, ",")
    hs.printf("[Zoom] Open settings (Cmd+,)")
end

function M.switchToPortrait()
    sendKey({"cmd"}, "l")
    hs.printf("[Zoom] Switch to portrait (Cmd+L)")
end

function M.switchToLandscape()
    sendKey({"cmd"}, "l")
    hs.printf("[Zoom] Switch to landscape (Cmd+L)")
end

function M.closeWindow()
    sendKey({"cmd"}, "w")
    hs.printf("[Zoom] Close window (Cmd+W)")
end

function M.toggleAlwaysOnTop()
    sendKey({"ctrl", "cmd"}, "t")
    hs.printf("[Zoom] Toggle always on top (Ctrl+Cmd+T)")
end

--------------------------------------------------------------------------------
-- Captions & Transcription
--------------------------------------------------------------------------------

function M.toggleCaptions()
    sendKey({"cmd", "shift"}, "j")
    hs.printf("[Zoom] Toggle captions (Cmd+Shift+J)")
end

function M.toggleTranscript()
    sendKey({"cmd", "shift"}, "t")
    hs.printf("[Zoom] Toggle transcript (Cmd+Shift+T)")
end

--------------------------------------------------------------------------------
-- Whiteboard (in-meeting)
--------------------------------------------------------------------------------

function M.whiteboardUndo()
    sendKey({"cmd"}, "z")
    hs.printf("[Zoom] Whiteboard undo (Cmd+Z)")
end

function M.whiteboardRedo()
    sendKey({"cmd", "shift"}, "z")
    hs.printf("[Zoom] Whiteboard redo (Cmd+Shift+Z)")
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
    isActive = isZoomWindow(win)

    if isActive and not wasActive then
        hs.printf("[Zoom] Activated")
        hs.alert.show("Zoom Mode", 0.5)
    elseif not isActive and wasActive then
        hs.printf("[Zoom] Deactivated")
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

    hs.printf("[Zoom] Module loaded - watching for Zoom app")
end

return M
