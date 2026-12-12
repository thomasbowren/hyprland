-- Backup copy of ~/.config/hypr/bindings.lua (Omarchy user bindings, outside this repo).
-- Not loaded by hyprland.lua; restore with: cp omaBindings.lua ~/.config/hypr/bindings.lua

-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")
hl.unbind("SUPER + SHIFT + M")
hl.unbind("SUPER + SHIFT + ALT + B")
-- hl.unbind("SUPER + SHIFT + F")
-- hl.unbind("SUPER + J")
-- hl.unbind("SUPER + K")
-- hl.unbind("SUPER + H")
-- hl.unbind("SUPER + L")
-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")
--
-- Apps
-- Cider
-- hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("sh.cider.Cider"), { description = "Cider Music Player" })
-- Zen Browser
-- hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("zen-browser"), { description = "Zen Browser" })

-- Webapps
--
-- Reddit
-- hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("omarchy-launch-webapp https://reddit.com"), { description = "Reddit" })

-- Controls
-- hl.bind("SUPER + Q", hl.dsp.window.close(), { description = "Gracefully close a window or process" })
-- hl.bind("SUPER + CTRL + Q", hl.dsp.window.kill(), { description = "Kill a window or process" })

-- BEGIN CHROMA SHORTCUT SETUP v1 (managed; do not edit)
require("hypr.chroma")
-- END CHROMA SHORTCUT SETUP
-- strata-installer: file-manager start
hl.unbind("SUPER + SHIFT + F")
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = "/usr/bin/strata" })
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)",
  "uwsm-app -- /usr/bin/strata \"$(omarchy-cmd-terminal-cwd)\"")
-- strata-installer: file-manager end

-- Navigation unification (2026-12-12)
local keyboard = require("default.hypr.keyboard")
local slash = keyboard.key("SLASH")

-- Monitor scaling (was SUPER+/ and SUPER+ALT+/) is dropped: use the bar/GUI.
-- SUPER+/ toggles the split (was SUPER+J); SUPER+ALT+/ cycles the layout
-- (was SUPER+L); SUPER+ALT+\ cycles it back (was SUPER+ALT+L).
o.rebind("SUPER + " .. slash, "Toggle window split", hl.dsp.layout("togglesplit"))
o.rebind("SUPER + ALT + " .. slash, "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.bind("SUPER + ALT + " .. keyboard.key("BACKSLASH"), "Cycle workspace layout back", "omarchy-hyprland-workspace-layout-toggle back")
hl.unbind("SUPER + ALT + L")

-- Keybindings help moves from SUPER+K to SUPER+F1 (matches the main Arch PC).
o.bind("SUPER + F1", "Keybindings", { menu = "learn.keybindings" })

-- Vim-style focus on the freed keys.
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus on lower window", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus on upper window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
