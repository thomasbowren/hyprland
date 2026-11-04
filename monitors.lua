------------------
---- MONITORS ----
------------------

-- AOC 32" 2K Curved VA-panel Monitor
hl.monitor({
	output = "DP-3",
	mode = "2560x1440@143.91Hz",
	cm = "wide",
	-- bitdepth = 10,
	-- Adjust the following values for HDR mode. Default values are commented out.
	-- sdrbrightness = 1,
	-- sdrsaturation = 1,
	position = "auto",
	scale = "1.25",
	vrr = 3,
})
