-- ============================================================================
--  THE PALETTE  -  every colour of Mirage, and only here
-- ============================================================================
-- groups.lua uses these names (p.bg, p.red, ...), never hex codes.
-- Change a colour here and every group that uses it changes too.
-- Users can also change them without editing this file:
--   require("mirage").setup({ palette = { bg = "#1a1e29" } })

return {
	bg = "#1f2430", -- the main editor background
	bg_light = "#282c37", -- cursor line, line numbers, floats, popup menu
	bg_lighter = "#393d46", -- visual selection, status line
	comment = "#7e7f80", -- comments, line numbers
	fg_dim = "#939392", -- less important text, delimiters
	fg = "#cccac2", -- normal text
	red = "#ed8274", -- variables, tags, errors
	orange = "#f4a771", -- numbers, constants
	yellow = "#facc6e", -- types, warnings
	green = "#87d96c", -- strings
	cyan = "#90e1c6", -- special characters, operators
	blue = "#6dcbfa", -- functions
	purple = "#dabafa", -- keywords

	none = "NONE", -- no colour (transparent)
}
