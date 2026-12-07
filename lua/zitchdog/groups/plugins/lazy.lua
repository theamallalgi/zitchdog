local M = {}

M.url = "https://github.com/folke/lazy.nvim"

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local groups = {
		LazyNormal = { bg = config.transparent_bg and "NONE" or palette.charcoal },
	}

	if config.clean_mode then
		---@type ZitchdogHighlights
		local clean = {
			LazyNormal = { fg = palette.partingwhite, bg = palette.black },
			LazyBorder = { fg = palette.mulberry, bg = palette.mulberry },
			LazyButton = { fg = palette.partingwhite, bg = palette.mulberry },
			LazyButtonActive = { fg = palette.partingwhite, bg = palette.partingblue, bold = true },
			LazyH1 = { fg = palette.partingwhite, bg = palette.partingblue, bold = true },
		}
		groups = vim.tbl_deep_extend("force", groups, clean)
	end

	return groups
end

return M
