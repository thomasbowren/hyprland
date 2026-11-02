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
-- Default behavior: when a workspace is created, if it is empty, launch a default application for that workspace
-- Create callback for Yazi on workspace 3 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "3" then
		hl.dispatch(hl.dsp.exec_cmd("kitty --class kitty-yazi -e yazi"))
	end
end)
-- Create callback for Ghostty on workspace 4 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "4" then
		hl.dispatch(hl.dsp.exec_cmd("ghostty"))
	end
end)
-- Create callback for Neovim on workspace 5 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "5" then
		hl.dispatch(hl.dsp.exec_cmd("kitty -e nvim"))
	end
end)
-- Create callback for VLC on workspace 6 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "6" then
		hl.dispatch(hl.dsp.exec_cmd("vlc"))
	end
end)
-- Create callback for Steam on workspace 7 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "7" then
		hl.dispatch(hl.dsp.exec_cmd("steam"))
	end
end)
-- Create callback for Zen Browser on workspace 8 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "8" then
		hl.dispatch(hl.dsp.exec_cmd("zen-browser"))
	end
end)
-- Create callback for Cider on workspace 9 creation
hl.on("workspace.created", function(ws)
	if ws.is_empty and ws.name == "9" then
		hl.dispatch(hl.dsp.exec_cmd("sh.cider.Cider"))
	end
end)
