# WorkLouder Creator Micro 2 + Obvious

Hammerspoon configuration for using the [WorkLouder Creator Micro 2](https://worklouder.cc/creator-micro/) macro keyboard with [Obvious](https://obvious.so), [Zoom](https://zoom.us), and studio equipment.

## What This Does

Each module is independently toggled via `config.lua` — enable only what you use:

- **Obvious**: Shortcuts for the Obvious productivity app
- **Zoom**: Meeting controls (mute, video, screen share, etc.)
- **Elgato**: Key Light brightness & color temperature with smooth easing
- **Insta360**: Pan/tilt Insta360 Link camera continuously via joystick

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

### 4. Configure Your Setup

```bash
cd ~/.hammerspoon
cp config.lua.example config.lua
```

Edit `config.lua` to enable the modules you need:

```lua
return {
    elgato_enabled = false,     -- Set true if you have an Elgato Key Light
    insta360_enabled = false,   -- Set true if you have an Insta360 Link
    obvious_enabled = true,     -- Obvious app shortcuts
    zoom_enabled = false,       -- Zoom meeting controls

    elgato = { ... },
    insta360 = { ... },
}
```

**Find your Elgato Key Light IP (if using Elgato):**
```bash
dns-sd -B _elg._tcp
# Then resolve the hostname:
dns-sd -G v4 elgato-key-light-XXXX.local
```

**Find your Insta360 device index (if using Insta360):**
```bash
~/.hammerspoon/bin/uvc-util --list-devices
```

### 5. Build uvc-util (for Insta360 only)

```bash
./scripts/build-uvc-util.sh
```

This requires Xcode Command Line Tools. The binary will be placed in `bin/uvc-util`.

### 6. Configure WorkLouder Input App

Download [WorkLouder Input](https://worklouder.cc/input/) and set up your layers:

**Layer 1 - Studio Control (Elgato + Insta360):**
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
| Key | Mapping |
|-----|---------|
| Keys 1-4 | F13-F16 |
| Shift+Keys 1-4 | Shift+F13-F16 |
| Ctrl+Keys 1-4 | Ctrl+F13-F16 |
| Alt+Keys 1-4 | Alt+F13-F16 |
| Dial CW/CCW | F21/F22 |
| Joystick | Ctrl+Shift+Cmd+Arrows |

**Layer 3 - Zoom:**
| Key | Mapping |
|-----|---------|
| Keys 1-4 | Cmd+Shift+F13-F16 |
| Alt+Keys 1-3 | Cmd+Shift+Alt+F13-F15 |

### 7. Reload Hammerspoon

Click the Hammerspoon menu bar icon and select "Reload Config", or:

```bash
open -g "hammerspoon://reload"
```

## Key Mappings Reference

### Studio Layer (Elgato + Insta360)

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
| Shift+F14 | Go Projects | Cmd+P |
| Shift+F15 | Go Tasks | Ctrl+6 |
| Shift+F16 | Go Library | Cmd+L |
| Ctrl+F13 | Switch workspace | Ctrl+W |
| Ctrl+F14 | Jump to project | Ctrl+J |
| Ctrl+F15 | Quick note | Cmd+Opt+N |
| Ctrl+F16 | Toggle assistant | Cmd+Shift+A |
| Alt+F13 | New thread | Ctrl+T |
| Alt+F14 | Toggle split view | Ctrl+\\ |
| Alt+F15 | Previous thread | Ctrl+[ |
| Alt+F16 | Next thread | Ctrl+] |
| Dial CW/CCW | Font size up/down | Cmd+Shift+=/- |
| Joystick | Arrow navigation | Arrow keys |

### Zoom Layer

| Input | Action | Shortcut Sent |
|-------|--------|---------------|
| Cmd+Shift+F13 | Mute/unmute | Cmd+Shift+A |
| Cmd+Shift+F14 | Push to talk | Space |
| Cmd+Shift+F15 | Toggle video | Cmd+Shift+V |
| Cmd+Shift+F16 | Toggle chat | Cmd+Shift+H |
| Cmd+Shift+Alt+F13 | Share screen | Cmd+Shift+S |
| Cmd+Shift+Alt+F14 | Pause share | Cmd+Shift+T |
| Cmd+Shift+Alt+F15 | End meeting | Cmd+Q |

The `zoom.lua` module includes 40+ additional Zoom shortcuts that can be bound to keys. See the module source for the full list.

## Customization

### Adding New Shortcuts

Each module (`obvious.lua`, `zoom.lua`, `elgato.lua`, `insta360.lua`) exports functions you can bind to any key in `init.lua`:

```lua
hs.hotkey.bind({}, "F13", obvious.myAction)
```

### Adding a New Module

1. Create `hammerspoon/mymodule.lua` following the existing pattern
2. Add `mymodule_enabled = false` to `config.lua.example`
3. Add the conditional load/init/bindings to `init.lua`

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

### Module not loading

Check the Hammerspoon console for the startup log:
```
=== Bangarang loaded ===
  Elgato:   disabled
  Insta360: disabled
  Obvious:  enabled
  Zoom:     disabled
```

Ensure the corresponding `_enabled` flag is set to `true` in your `config.lua`.

### Hammerspoon permissions

Grant Hammerspoon accessibility permissions in:
System Settings > Privacy & Security > Accessibility

## License

MIT
