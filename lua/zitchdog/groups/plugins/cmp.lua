local M = {}

M.url = "https://github.com/hrsh7th/nvim-cmp"

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local bg = config.transparent_bg and "NONE" or palette.black
	local groups = {
		CmpItemKindText = { bg = "NONE", fg = palette.magenta },
		CmpItemKind = { bg = "NONE", fg = palette.magenta },
		CmpItemAbbr = { bg = "NONE", fg = palette.magenta },
		CmpItemAbbrMatch = { bg = "NONE", fg = palette.green, bold = true },
		CmpItemAbbrMatchFuzzy = { bg = "NONE", fg = palette.orange },
    -- custom groups
		CmpNormal = { bg = bg, fg = palette.magenta },
		CmpBorder = { bg = bg, fg = palette.magenta },
		CmpCursorLine = {
			bg = config.transparent_bg and "NONE" or palette.lightblack,
			fg = palette.magenta,
			bold = true,
		},
	}

	return groups
end

return M
