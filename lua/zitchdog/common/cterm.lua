local M = {}

local cube = { 0, 95, 135, 175, 215, 255 }

-- INFO: nearest cube level; ties go to the lower level, same as a first-wins linear scan
---@param v integer 0..255
---@return integer index 0..5
local function cubeIndex(v)
	if v < 48 then
		return 0
	elseif v <= 115 then
		return 1
	elseif v <= 155 then
		return 2
	elseif v <= 195 then
		return 3
	elseif v <= 235 then
		return 4
	end
	return 5
end

---@param rgb integer 0xRRGGBB
---@return integer index xterm 256 color index
function M.fromRgb(rgb)
	local r = math.floor(rgb / 65536)
	local g = math.floor(rgb / 256) % 256
	local b = rgb % 256

	local ri, gi, bi = cubeIndex(r), cubeIndex(g), cubeIndex(b)
	local cubeDist = (r - cube[ri + 1]) ^ 2 + (g - cube[gi + 1]) ^ 2 + (b - cube[bi + 1]) ^ 2

	-- dark themes live near black, so the 24-step gray ramp often beats the 6x6x6 cube
	local step = math.min(23, math.max(0, math.floor(((r + g + b) / 3 - 8) / 10 + 0.5)))
	local gray = 8 + 10 * step
	local grayDist = (r - gray) ^ 2 + (g - gray) ^ 2 + (b - gray) ^ 2

	if grayDist < cubeDist then
		return 232 + step
	end
	return 16 + 36 * ri + 6 * gi + bi
end

-- INFO: returns "NONE" when hex is not "#rrggbb"
---@param hex string
---@return integer|"NONE"
function M.fromHex(hex)
	local digits = hex:match("^#(%x%x%x%x%x%x)$")
	if not digits then
		return "NONE"
	end
	return M.fromRgb(tonumber(digits, 16))
end

return M
