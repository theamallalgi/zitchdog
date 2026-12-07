local M = {}

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local groups = {
		-- TODO: replace the hex codes
		RunnerTitle = { fg = palette.partingwhite, bg = palette.partingblue, bold = true },
		RunnerBorder = { fg = palette.ash, bg = palette.ash },
		RunnerNormal = { bg = palette.ash, fg = palette.partingwhite },
		RunnerError = { bg = palette.maroon, fg = palette.red },
		RunnerWarn = { bg = palette.umber, fg = palette.yellow },
		RunnerHint = { bg = palette.indigo, fg = palette.blue },
		TrailingSpace = { fg = palette.slate, bg = palette.amethyst },
	}

	if config.clean_mode then
		---@type ZitchdogHighlights
		local clean = {
			RunnerTitle = { fg = palette.partingwhite, bg = palette.partingblue, bold = true },
			RunnerBorder = { fg = palette.ash, bg = palette.ash },
			RunnerNormal = { bg = palette.ash, fg = palette.partingwhite },
		}
		groups = vim.tbl_deep_extend("force", groups, clean)
	end

	return groups
end

return M
