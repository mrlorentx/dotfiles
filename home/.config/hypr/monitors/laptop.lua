-- Monitors for the laptop profile (Framework 13). Loaded by ../monitors.lua
-- when the machine's chassis is a laptop.

-- Home 32" 4K (matched by description, since the port name changes between docks/cables):
-- scale 1.2 matches the look of a 27" 4K.
hl.monitor({
	output = "desc:Lenovo Group Limited Y32p-30 U1HN8KK0",
	mode = "3840x2160@144",
	position = "auto",
	scale = 1.4,
})
