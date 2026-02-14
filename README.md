# WorkLouder Creator Micro 2 + Obvious

Hammerspoon configuration for using the [WorkLouder Creator Micro 2](https://worklouder.cc/creator-micro/) macro keyboard with [Obvious](https://obvious.so) and studio equipment.

## What This Does

- **Dial (top-left)**: Control Elgato Key Light brightness with smooth easing
- **Joystick (top-right)**: Pan/tilt Insta360 Link camera continuously while held
- **Keys**: Obvious app shortcuts for power-user workflows

## Hardware

- [WorkLouder Creator Micro 2](https://worklouder.cc/creator-micro/) - 13 keys + dial + joystick
- [Elgato Key Light](https://www.elgato.com/en/key-light) (optional) - HTTP API control
- [Insta360 Link](https://www.insta360.com/product/insta360-link) (optional) - UVC PTZ control

## Installation

### 1. Install Hammerspoon

```bash
brew install --cask hammerspoon
```

### 2. Clone This Repo

```bash
git clone https://github.com/FlatFilers/worklouder-obvious.git
cd worklouder-obvious
```

### 3. Set Up Hammerspoon Config

```bash
# Back up existing config if you have one
mv ~/.hammerspoon ~/.hammerspoon.backup

# Symlink this repo's config
ln -s $(pwd)/hammerspoon ~/.hammerspoon
```

### 4. Configure Your Devices

```bash
cd ~/.hammerspoon
cp config.lua.example config.lua
```

Edit `config.lua` with your settings:

**Find your Elgato Key Light IP:**
```bash
dns-sd -B _elg._tcp
# Then resolve the hostname:
dns-sd -G v4 elgato-key-light-XXXX.local
```

**Find your Insta360 device index:**
```bash
~/.hammerspoon/bin/uvc-util --list-devices
```

### 5. Build uvc-util (for Insta360)

```bash
./scripts/build-uvc-util.sh
```

This requires Xcode Command Line Tools. The binary will be placed in `bin/uvc-util`.

### 6. Configure WorkLouder Input App

Download [WorkLouder Input](https://worklouder.cc/input/) and set up your layers:

**Layer 1 - Studio Control:**
| Key | Mapping |
|-----|---------|
| Dial CW | F17 |
| Dial CCW | F18 |
| Dial Press | F19 |
| Key 1 | F20 |
| Joystick Up | Ctrl+Shift+Alt+Up |
| Joystick Down | Ctrl+Shift+Alt+Down |
| Joystick Left | Ctrl+Shift+Alt+Left |
| Joystick Right | Ctrl+Shift+Alt+Right |

**Layer 2 - Obvious:**
| Key | Mapping | Action |
|-----|---------|--------|
| Key 1 | F13 | Search (Cmd+K) |
| Key 2 | F14 | New Project |
| Key 3 | F15 | Toggle Sidebar |
| Key 4 | F16 | Go Back (Esc) |
| Shift+Key 1 | Shift+F13 | Go Home |
| Shift+Key 2 | Shift+F14 | Go Projects |
| Shift+Key 3 | Shift+F15 | Go Tasks |
| Shift+Key 4 | Shift+F16 | Go Library |
| Alt+Key 1 | Alt+F13 | New Thread |
| Alt+Key 2 | Alt+F14 | Toggle Split View |
| Alt+Key 3 | Alt+F15 | Previous Thread |
| Alt+Key 4 | Alt+F16 | Next Thread |

### 7. Reload Hammerspoon

Click the Hammerspoon menu bar icon and select "Reload Config", or:

```bash
open -g "hammerspoon://reload"
```

## Key Mappings Reference

### Studio Layer (Default)

| Input | Action |
|-------|--------|
| Dial rotate | Elgato brightness up/down |
| Dial press | Toggle light on/off |
| F20 (Key 1) | Toggle color temperature (morning/evening) |
| Joystick hold | Pan/tilt Insta360 camera continuously |

### Obvious Layer

| Input | Action | Shortcut Sent |
|-------|--------|---------------|
| F13 | Open search | Cmd+K |
| F14 | New project | Cmd+N |
| F15 | Toggle sidebar | Cmd+B |
| F16 | Go back | Escape |
| Shift+F13 | Go Home | Ctrl+1 |
| Shift+F14 | Go Projects | Ctrl+2 |
| Shift+F15 | Go Tasks | Ctrl+6 |
| Shift+F16 | Go Library | Ctrl+7 |
| Ctrl+F13 | Switch workspace | Ctrl+W |
| Ctrl+F14 | Jump to project | Ctrl+J |
| Ctrl+F15 | Quick note | Cmd+Opt+N |
| Ctrl+F16 | Toggle theme | Ctrl+Shift+D |
| Alt+F13 | New thread | Ctrl+T |
| Alt+F14 | Toggle split view | Ctrl+\ |
| Alt+F15 | Previous thread | Ctrl+[ |
| Alt+F16 | Next thread | Ctrl+] |

## Customization

### Adding New Shortcuts

Edit `hammerspoon/obvious.lua` to add new shortcut functions:

```lua
function M.myNewShortcut()
    sendKey({"cmd", "shift"}, "x")
    hs.printf("[Obvious] My new shortcut")
end
```

Then bind it in `hammerspoon/init.lua`:

```lua
hs.hotkey.bind({}, "F13", obvious.myNewShortcut)
```

### Adjusting Light Animation

In `config.lua`, adjust `elgato.step` for faster/slower brightness changes.

The animation uses ease-out cubic for smooth deceleration. Edit `hammerspoon/elgato.lua` to change the easing function or duration.

### Camera Movement Speed

Adjust `insta360.moveSpeed` and `insta360.moveInterval` in `config.lua` for different pan/tilt speeds.

## Troubleshooting

### Elgato light not responding

1. Check the IP address is correct in `config.lua`
2. Ensure your computer is on the same network as the light
3. Test with: `curl http://YOUR_IP:9123/elgato/lights`

### Insta360 camera not moving

1. Run `uvc-util --list-devices` to find the correct device index
2. Ensure no other app (Zoom, etc.) is using the camera
3. Try different `deviceIndex` values in `config.lua`

### Hammerspoon permissions

Grant Hammerspoon accessibility permissions in:
System Settings > Privacy & Security > Accessibility

## License

MIT
