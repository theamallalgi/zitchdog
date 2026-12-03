local config = require("zitchdog.config")

local M = {}

---@param opts ZitchdogConfig?
function M.setup(opts)
	config.options = vim.tbl_deep_extend("force", config.options, opts or {})
end

---@param opts ZitchdogConfig?
function M.load(opts)
	if opts then
		M.setup(opts)
	end

	local options = config.options

	vim.o.termguicolors = true
	vim.o.background = "dark"

	local core = require("zitchdog.common.core")
	local palette = core.createPaletteByVariant(options.variant, options)

	core.createTheme(palette, options)

	-- `hi clear` inside createTheme can unset g:colors_name, so set it afterwards.
	-- lualine's `auto` theme and the ColorScheme autocmd below both read it.
	vim.g.colors_name = "zitchdog-" .. options.variant

	vim.api.nvim_exec_autocmds("ColorScheme", { pattern = vim.g.colors_name })
end

return M


