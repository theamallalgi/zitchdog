-- lua/zitchdog/groups/core/prive.lua: extra groups

-- INFO: custom groups, no additions to this file will be accepted.

local M = {}

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	return {
		RunnerTitle = { fg = palette.partingwhite, bg = palette.partingblue, bold = true },
		RunnerBorder = { fg = palette.ash, bg = palette.ash },
		RunnerNormal = { bg = palette.ash, fg = palette.partingwhite },
		RunnerError = { bg = palette.maroon, fg = palette.red },
		RunnerWarn = { bg = palette.umber, fg = palette.yellow },
		RunnerHint = { bg = palette.indigo, fg = palette.blue },
		TrailingSpace = { fg = palette.slate, bg = palette.amethyst },
	}
end

return M
