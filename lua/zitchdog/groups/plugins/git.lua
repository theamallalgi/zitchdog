local M = {}

M.url = "https://github.com/lewis6991/gitsigns.nvim"

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local groups = {
		-- native git buffer stuff (try: git commit --verbose)
		diffAdded = { fg = palette.green, bg = palette.pine },
		diffRemoved = { fg = palette.red, bg = palette.maroon },
		diffChanged = { fg = palette.blue, bg = palette.indigo },
		diffFile = { fg = palette.partingwhite, bg = palette.partingblue, bold = false },
		diffIndexLine = { fg = palette.pink },
		diffOldFile = { fg = palette.orange },
		diffNewFile = { fg = palette.green },
		diffLine = { fg = palette.purple },
		gitcommitDiff = { fg = palette.slate },

		-- gitsigns.nvim: see https://github.com/lewis6991/gitsigns.nvim
		GitSignsAddLn = { fg = "NONE", bg = palette.blendingGreen },
		GitSignsChangeLn = { fg = "NONE", bg = palette.blendingBlue },
		GitSignsDeleteLn = { fg = "NONE", bg = palette.blendingRed },
		GitSignsAddInline = { fg = "NONE", bg = palette.blendingGreen },
		GitSignsChangeInline = { fg = "NONE", bg = palette.blendingBlue },
		GitSignsDeleteInline = { fg = "NONE", bg = palette.blendingRed },
	}
	return groups
end

return M
