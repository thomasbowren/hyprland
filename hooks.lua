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

-- Return a notify function that replaces its own previous notification so quick changes don't stack them
local function replacing_notifier()
	local previous

	return function(text)
		if previous and previous:is_alive() then
			previous:dismiss()
		end

		previous = hl.notification.create({ text = text, timeout = 5000, icon = "ok" })
	end
end

local notify_submap = replacing_notifier()

-- Create notification when submap is changed
hl.on("keybinds.submap", function(s)
	if s == "" then
		notify_submap("Universal Keybinds Active")
	else
		notify_submap(Titlecase(s) .. " Submap Active")
	end
end)

-- Shared by workspace and layout notifications; global so advanced.lua can use it for layout changes
NotifyWorkspace = replacing_notifier()

-- Create notification when the visible workspace changes, showing its name and layout
-- Uses the same workspace lookup as layout_bind in advanced.lua: an open special workspace takes priority
local function notify_workspace()
	local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()

	if not workspace then
		return
	end

	local label
	if workspace.special then
		label = Titlecase((workspace.name:gsub("^special:", ""))) .. " Special Workspace"
	else
		label = "Workspace " .. workspace.name
	end

	NotifyWorkspace(label .. " Active (" .. Titlecase(workspace.tiled_layout) .. ")")
end

hl.on("workspace.active", notify_workspace)
hl.on("workspace.special_active", notify_workspace) -- Fires on both open and close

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
