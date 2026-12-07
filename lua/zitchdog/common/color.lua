---@alias RGB [number, number, number]

local color = {}

---@param hexstr string
---@return RGB
local function hexToRGB(hexstr)
	local hex = "[abcdef0-9][abcdef0-9]"
	local pat = "^#(" .. hex .. ")(" .. hex .. ")(" .. hex .. ")$"
	hexstr = string.lower(hexstr)

	assert(string.find(hexstr, pat) ~= nil, "hexToRGB: invalid hexstr: " .. tostring(hexstr))

	local r, g, b = string.match(hexstr, pat)
	return { tonumber(r, 16), tonumber(g, 16), tonumber(b, 16) }
end

---@param fg string
---@param bg string
---@param alpha number
---@return string
function color.blend(fg, bg, alpha)
	local fgRGB = hexToRGB(fg)
	local bgRGB = hexToRGB(bg)

	local blendChannel = function(i)
		local ret = (alpha * fgRGB[i] + ((1 - alpha) * bgRGB[i]))

		return math.floor(math.min(math.max(0, ret), 255) + 0.5)
	end

	return string.format("#%02X%02X%02X", blendChannel(1), blendChannel(2), blendChannel(3))
end

---@param hex string
---@param amount number
---@param bg string
---@return string
function color.darken(hex, amount, bg)
	return color.blend(hex, bg, math.abs(amount))
end

---@param hex string
---@param amount number
---@param fg string
---@return string
function color.lighten(hex, amount, fg)
	return color.blend(hex, fg, math.abs(amount))
end

return color
