local M = {}

M.url = "https://github.com/mbbill/undotree"

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local groups = {
		UndotreeDiffAdd = { fg = "NONE", bg = palette.blendingGreen },
		UndotreeDiffChange = { fg = "NONE", bg = palette.blendingBlue },
		UndotreeDiffDelete = { fg = "NONE", bg = palette.blendingRed },
	}
	return groups
end

return M
