-----------------------------------
------------- WINDOWS -------------
-----------------------------------
---
----- Layer rules also return a handle.
----- local overlayLayerRule = hl.layer_rule({
-----     name  = "no-anim-overlay",
-----     match = { namespace = "^my-overlay$" },
-----     no_anim = true,
----- })
----- overlayLayerRule:set_enabled(false)
---
----- Hyprland-run windowrule
---hl.window_rule({
---	name = "move-hyprland-run",
---	match = { class = "hyprland-run" },
---
---	move = "20 monitor_h-120",
---	float = true,
---})
---
---local suppressMaximizeRule = hl.window_rule({
---	-- Ignore maximize requests from all apps. You'll probably like this.
---	name = "suppress-maximize-events",
---	match = { class = ".*" },
---
---	suppress_event = "maximize",
---})
----- suppressMaximizeRule:set_enabled(false)
---
---- App-Specific Window Rules ----
-- Workspace placement is slot-based, not a literal workspace id. Omarchy gives
-- every monitor its own block of ten workspaces (laptop panel and external
-- display get different id ranges), so `workspace = "8"` only ever matched one
-- monitor. A window.open handler resolves "slot 8" to the focused monitor's own
-- workspace via o.workspaces.workspace_id(). See hooks.lua for the same idea.
local class_slots = {
	["org.gnome.Nautilus"] = 3,
	["io.github.lgse.Strata"] = 3,
	["foot"] = 4,
	["org.omarchy.nvim"] = 5,
	["libreoffice-startcenter"] = 5,
	["steam"] = 7,
	["chromium"] = 8,
	["chrome-kagjipnehcllifflbmgifjnokehhondf-Default"] = 8, -- WGU
	["zen"] = 8,
	-- ["librewolf"] = 8,
	["chrome-youtube.com__-Default"] = 6,
	["vlc"] = 6,
	-- ["mpv"] = 6,
	["cider"] = 9, -- tiled only; floating mini player is left alone
	["omatunes"] = 9,
	["chrome-pocketcasts.com__podcasts-Default"] = 9,
}

hl.on("window.open", function(window)
	local slot = window and class_slots[window.class or ""]
	if not slot then
		return
	end
	if window.class == "cider" and window.floating then
		return
	end
	local monitor = hl.get_active_monitor() or window.monitor
	if not monitor then
		return
	end
	hl.dispatch(hl.dsp.window.move({
		workspace = tostring(o.workspaces.workspace_id(monitor, slot)),
		follow = true,
		window = "address:" .. window.address,
	}))
end)

-- Cider opacity (placement is handled above)
hl.window_rule({
	name = "music_rule",
	match = {
		class = "cider",
		float = false,
	},
	opacity = "1.0 override 0.7 override 0.7 override",
})

-- hl.window_rule({
-- 	name = "cider_miniPlayer_rule",
-- 	match = {
-- 		class = "Cider",
-- 		float = true,
-- 	},
-- 	persistent_size = true,
-- })

-- hl.window_rule({
-- 	name = "imv_rule",
-- 	match = {
-- 		class = "imv",
-- 	},
-- 	float = true,
-- })

-- Set opacity of ghostty respective to its active, inactive, or fullscreen status
hl.window_rule({
	name = "ghostty_fullscreen_rule",
	match = { class = "com.mitchellh.ghostty" },
	opacity = "1.0 override 0.8 override 0.7 override",
})
---
----- Rule to correct pixelated fonts in Steam
---hl.window_rule({
---	-- Fix some dragging issues with XWayland
---	name = "fix-xwayland-drags",
---	match = {
---		class = "^$",
---		title = "^$",
---		xwayland = true,
---		float = true,
---		fullscreen = false,
---		pin = false,
---	},
---
---	no_focus = true,
---})
-----TODO: Create a dynamic tag dispatcher to trigger floating_rule
---hl.window_rule({
---	name = "floating_rule",
---	match = {
---		tag = "floating_window*",
---	},
---	float = true,
---})
