--------------------------------
--------- WORKSPACES -----------
--------------------------------

-- Example workspace rules that are useful
-- hl.workspace_rule({ workspace = "1", monitor = "eDP-1", persistent = true })
-- hl.workspace_rule({ workspace = "2", monitor = "eDP-1", persistent = true })
-- hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1", persistent = true })
-- hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1", persistent = true })
-- hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", persistent = true })

-- Default apps to launch per given workspace
-- hl.workspace_rule({ workspace = "3", on_created_empty = "ghostty -e yazi" })
-- hl.workspace_rule({ workspace = "4", on_created_empty = "ghostty" })
-- hl.workspace_rule({ workspace = "5", on_created_empty = "omarchy-launch-editor" })
-- hl.workspace_rule({ workspace = "6", on_created_empty = "omarchy-launch-webapp https://youtube.com/" })
-- hl.workspace_rule({ workspace = "7", on_created_empty = "steam" })
-- hl.workspace_rule({ workspace = "8", on_created_empty = "zen-browser" })
-- hl.workspace_rule({ workspace = "9", on_created_empty = "sh.cider.Cider" })
