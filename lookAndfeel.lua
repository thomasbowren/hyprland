--------------------------
------- LOOK AND FEEL ----
--------------------------
----- Set xwayland apps to use their preferred resolution (e.g. steam)
---hl.config({
---	xwayland = {
---		force_zero_scaling = true,
---	},
---})
-- Current Omarchy theme's active border color (updates whenever the theme changes).
-- The theme's hyprland.lua keeps it in a file-local, so read the value from the file.
local function theme_border_color()
	local fallback = "rgba(33ccffee)"
	local f = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme/hyprland.lua", "r")
	if not f then return fallback end
	local src = f:read("*a")
	f:close()
	local rhs = src:match("local%s+active_border_color%s*=%s*([^\n]+)")
	local chunk = rhs and load("return " .. rhs)
	local ok, value = false, nil
	if chunk then ok, value = pcall(chunk) end
	if not ok or value == nil then return fallback end
	if type(value) == "table" then value = value.colors and value.colors[1] end
	return value or fallback
end
local border_color = theme_border_color()
-- Current Omarchy theme's darker_background as the shadow color (keeps the same ee alpha).
local function theme_shadow_color()
	local fallback = 0xee1a1a1a
	local f = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme/colors.toml", "r")
	if not f then return fallback end
	local src = f:read("*a")
	f:close()
	local hex = src:match('darker_background%s*=%s*"#(%x%x%x%x%x%x)"')
	if not hex then return fallback end
	return "rgba(" .. hex .. "ee)"
end
local shadow_color = theme_shadow_color()
---
----- Refer to https://wiki.hypr.land/Configuring/Basics/$$Variables/
hl.config({
---	general = {
---		gaps_in = 5,
---		gaps_out = 10,
---
---		border_size = 2,
---
---		col = {
---			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
---			inactive_border = "rgba(595959aa)",
---		},
---
---		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
---		resize_on_border = true,
---
---		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
---		allow_tearing = false,
---
---		layout = "dwindle",
---	},
---
decoration = {
---		rounding = 20,
---		rounding_power = 2,
---
---		-- Change transparency of focused and unfocused windows
---		active_opacity = 1.0,
---		inactive_opacity = 0.9,
---
  shadow = {
    enabled = true,
    range = 4,
    render_power = 3,
    color = shadow_color,
  },
---
---		blur = {
---			enabled = true,
---			size = 3,
---			passes = 2,
---			vibrancy = 0.1696,
---		},
---
  glow = {
    enabled = true,
    range = 10,
    render_power = 3,
    color = border_color,
    -- color_inactive = unset
  },
},
---
---	animations = {
---		enabled = true,
---	},
})
---
----- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
---hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
---hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
---hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
---hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
---hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
---
----- Default springs
---hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })
---
---hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
---hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
---hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
---hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
---hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
---hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
---hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
---hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
---hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
---hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
---hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
---hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
---hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
---hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
---hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
---hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
---hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
---
----- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
----- "Smart gaps" / "No gaps when only"
----- uncomment all if you wish to use that.
----- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
----- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
----- hl.window_rule({
-----     name  = "no-gaps-wtv1",
-----     match = { float = false, workspace = "w[tv1]" },
-----     border_size = 0,
-----     rounding    = 0,
----- })
----- hl.window_rule({
-----     name  = "no-gaps-f1",
-----     match = { float = false, workspace = "f[1]" },
-----     border_size = 0,
-----     rounding    = 0,
----- })
---
----- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
---hl.config({
---	dwindle = {
---		preserve_split = true, -- You probably want this
---		force_split = 2,
---	},
---})
---
----- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
---hl.config({
---	master = {
---		new_status = "master",
---	},
---})
---
----- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
---hl.config({
---	scrolling = {
---		fullscreen_on_one_column = true,
---	},
---})
