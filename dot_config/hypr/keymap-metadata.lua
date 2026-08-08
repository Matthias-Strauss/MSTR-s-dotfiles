-- Metadata-only source for Noctalia's vanilla keymap plugin.
-- Hyprland does not load this file; the plugin uses it for categories and
-- description patterns while obtaining live bindings through hyprctl.

-- 1. Launcher / System
hl.bind("SUPER + SUPER_L", nil, { description = "Application Launcher" })
hl.bind("CTRL + ALT + Delete", nil, { description = "Session Menu" })
hl.bind("SUPER + N", nil, { description = "Show Notifications" })
hl.bind("CTRL + ALT + C", nil, { description = "Clear Notifications" })
hl.bind("SUPER + L", nil, { description = "Lock Screen" })
hl.bind("SUPER + ALT + L", nil, { description = "Restart Noctalia and Lock" })
hl.bind("CTRL + SUPER + SHIFT + R", nil, { description = "Stop Noctalia" })
hl.bind("CTRL + SUPER + ALT + R", nil, { description = "Restart Noctalia" })

-- 2. Workspaces
hl.bind("SUPER + 1", nil, { description = "Switch to Workspace " .. i })
hl.bind("SUPER + ALT + 1", nil, { description = "Move Window to Workspace " .. i })
hl.bind("CTRL + SUPER + 1", nil, { description = "Switch to Workspace " .. i .. " in Another Group" })
hl.bind("CTRL + SUPER + ALT + 1", nil, { description = "Move Window to Workspace " .. i .. " in Another Group" })
hl.bind("SUPER + Left", nil, { description = "Previous Workspace" })
hl.bind("SUPER + Right", nil, { description = "Next Workspace" })
hl.bind("SUPER + ALT + Left", nil, { description = "Move Window to Previous Workspace" })
hl.bind("SUPER + ALT + Right", nil, { description = "Move Window to Next Workspace" })
hl.bind("SUPER + S", nil, { description = "Toggle Special Workspace" })
hl.bind("CTRL + SHIFT + Escape", nil, { description = "Toggle System Monitor Workspace" })
hl.bind("SUPER + M", nil, { description = "Toggle Music Workspace" })
hl.bind("SUPER + D", nil, { description = "Toggle Communication Workspace" })
hl.bind("SUPER + R", nil, { description = "Toggle Todo Workspace" })

-- 3. Windows
hl.bind("SUPER + Left", nil, { description = "Focus " .. dir })
hl.bind("SUPER + SHIFT + Left", nil, { description = "Move Window " .. dir })
hl.bind("ALT + Tab", nil, { description = "Next Window" })
hl.bind("SHIFT + ALT + Tab", nil, { description = "Previous Window" })
hl.bind("CTRL + ALT + Tab", nil, { description = "Next Window Group" })
hl.bind("CTRL + SHIFT + ALT + Tab", nil, { description = "Previous Window Group" })
hl.bind("SUPER + Comma", nil, { description = "Toggle Window Group" })
hl.bind("SUPER + SHIFT + Comma", nil, { description = "Lock Active Window Group" })
hl.bind("SUPER + U", nil, { description = "Move Window Out of Group" })
hl.bind("SUPER + P", nil, { description = "Pin Window" })
hl.bind("SUPER + ALT + P", nil, { description = "Toggle Pseudo Tiling" })
hl.bind("SUPER + J", nil, { description = "Toggle Split" })
hl.bind("SUPER + F", nil, { description = "Fullscreen Window" })
hl.bind("SUPER + ALT + F", nil, { description = "Maximize Window" })
hl.bind("SUPER + ALT + Space", nil, { description = "Toggle Floating" })
hl.bind("SUPER + Q", nil, { description = "Close Window" })
hl.bind("SUPER + Minus", nil, { description = "Resize Window" })
hl.bind("SUPER + Z", nil, { description = "Move Window with Mouse" })
hl.bind("SUPER + X", nil, { description = "Resize Window with Mouse" })
hl.bind("CTRL + SUPER + Backslash", nil, { description = "Center Window" })
hl.bind("CTRL + SUPER + ALT + Backslash", nil, { description = "Resize and Center Window" })
hl.bind("SUPER + ALT + Backslash", nil, { description = "Picture-in-Picture Window" })

-- 4. Applications
hl.bind("SUPER + T", nil, { description = "Open Terminal" })
hl.bind("SUPER + W", nil, { description = "Open Browser" })
hl.bind("SUPER + C", nil, { description = "Open Editor" })
hl.bind("SUPER + E", nil, { description = "Open File Manager" })
hl.bind("CTRL + ALT + V", nil, { description = "Open Audio Settings" })

-- 5. Screenshots
hl.bind("SUPER + 0", nil, { description = "Custom Hyprland Shortcut" })
hl.bind("Print", nil, { description = "Screenshot Fullscreen" })
hl.bind("SUPER + SHIFT + S", nil, { description = "Screenshot Region" })
hl.bind("SUPER + SHIFT + ALT + S", nil, { description = "Screenshot and Select Monitor" })

-- 6. Media
hl.bind("XF86MonBrightnessUp", nil, { description = "Brightness Up" })
hl.bind("XF86MonBrightnessDown", nil, { description = "Brightness Down" })
hl.bind("XF86AudioPlay", nil, { description = "Play / Pause Media" })
hl.bind("XF86AudioNext", nil, { description = "Next Track" })
hl.bind("XF86AudioPrev", nil, { description = "Previous Track" })
hl.bind("XF86AudioMute", nil, { description = "Toggle Volume Mute" })
hl.bind("XF86AudioMicMute", nil, { description = "Toggle Microphone Mute" })
hl.bind("XF86AudioRaiseVolume", nil, { description = "Volume Up" })
hl.bind("XF86AudioLowerVolume", nil, { description = "Volume Down" })
hl.bind("CTRL + SUPER + Backspace", nil, { description = "Stop Media" })

-- 7. Utilities
hl.bind("SUPER + ALT + F12", nil, { description = "Toggle Keyboard Backlight" })
hl.bind("SUPER + SHIFT + L", nil, { description = "Suspend and Hibernate" })
hl.bind("SUPER + V", nil, { description = "Clipboard History" })
hl.bind("SUPER + ALT + V", nil, { description = "Clear Clipboard" })
hl.bind("SUPER + Period", nil, { description = "Emoji Picker" })
