--- Hooks and Callbacks ---

-- Define string titlecase function
function Titlecase(str)
	local result = ""
	for word in string.gmatch(str, "%S+") do
		local first = string.sub(word, 1, 1):upper()
		local rest = string.sub(word, 2):lower()
		result = result .. first .. rest .. " "
	end
	return result:sub(1, -2) -- Remove the trailing space
end

-- Create notification when submap is changed
hl.on("keybinds.submap", function(s)
	if s == "" then
		hl.notification.create({ text = "Universal Keybinds Active", timeout = 5000, icon = "ok" })
	else
		hl.notification.create({ text = Titlecase(s) .. " Submap Active", timeout = 5000, icon = "ok" })
	end
end)

-- Create Lua handler for workspace changes
--
-- Default behavior: when a workspace is created empty, launch a default
-- application for its slot (1-10).
--
-- Omarchy gives each monitor its own block of ten workspace ids (e.g. 1-10 on
-- one monitor, 21-30 on another), so ws.name == "4" only matched one monitor.
-- Reduce the id to its slot so slot 4 launches Ghostty on any monitor.
local slot_apps = {
	[3] = "kitty --class kitty-yazi -e yazi",
	[4] = "ghostty",
	-- Laptop panel: Omarchy's own editor launcher (same as SUPER + SHIFT + N),
	-- sized sensibly for the small screen. External monitor: kitty + nvim.
	[5] = function(monitor)
		local name = monitor and monitor.name or ""
		if name:match("^eDP") or name:match("^LVDS") or name:match("^DSI") then
			return "omarchy-launch-editor"
		end
		return "kitty -e nvim"
	end,
	[6] = "vlc",
	[7] = "steam",
	[8] = "zen-browser",
	[9] = "sh.cider.Cider",
}

hl.on("workspace.created", function(ws)
	if not ws.is_empty or not ws.id or ws.id <= 0 then
		return
	end
	local cmd = slot_apps[(ws.id - 1) % 10 + 1]
	if type(cmd) == "function" then
		cmd = cmd(ws.monitor or hl.get_active_monitor())
	end
	if cmd then
		hl.dispatch(hl.dsp.exec_cmd(cmd))
	end
end)
