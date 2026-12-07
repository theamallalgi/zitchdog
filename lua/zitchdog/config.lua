local M = {}

---@alias ZitchdogVariant
---| "grape"
---| "pine"

-- INFO: what a caller may pass to setup() and load(): every field optional.
---@class ZitchdogConfig
---@class ZitchdogOpts
---@field variant ZitchdogVariant?
---@field transparent_bg boolean?
---@field disable_cursorline boolean?
---@field italic_comments boolean?
---@field clean_mode boolean?
---@field fg string?
---@field bg string?
---@field colors table<string, string>?

-- INFO: the resolved options: the same fields with every default filled in
---@class ZitchdogConfig: ZitchdogOpts
---@field variant ZitchdogVariant the default colorscheme variant
---@field transparent_bg boolean
---@field disable_cursorline boolean
---@field italic_comments boolean
---@field clean_mode boolean
---@field colors table<string, string>

---@type ZitchdogConfig
M.options = {
	variant = "grape", -- the default colorscheme variant
	transparent_bg = false, -- boolean, toggles a transparent background
	disable_cursorline = true, -- boolean, hides CursorLine highlight by matching it to bg
	italic_comments = false, -- boolean, toggles italic comments
	clean_mode = false, -- boolean, toggles the opinionated clean look
	fg = nil, -- override the base foreground (defaults to the variant's white)
	bg = nil, -- override the base background (defaults to the variant's black; ignored when transparent_bg = true)
	colors = {}, -- override any specific palette color, e.g. { red = "#e4384c", purple = "#8543e4" }
}

return M
