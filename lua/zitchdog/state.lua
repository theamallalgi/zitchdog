-- lua/zitchdog/state.lua: shared state

-- INFO: keeps the palette and options of the last load, so companion modules such as the lualine theme stay in sync.
-- INFO: written by createTheme() in common/core.lua, read by colors.lua.

local M = {}

---@class ZitchdogState
---@field palette ZitchdogPalette
---@field config ZitchdogConfig

---@type ZitchdogPalette?
M.palette = nil
---@type ZitchdogConfig?
M.config = nil

---@param palette ZitchdogPalette
---@param config ZitchdogConfig
function M.set(palette, config)
	M.palette = palette
	M.config = config
end

---@return ZitchdogPalette? palette
---@return ZitchdogConfig? config
function M.get()
	return M.palette, M.config
end

return M
