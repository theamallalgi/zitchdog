local M = {}

local toCterm = require("zitchdog.common.cterm").fromHex

---@param fg string
---@param bg string
---@return table
local function pair(fg, bg)
	return { fg, bg, toCterm(fg), toCterm(bg) }
end

---@param p ZitchdogPalette
---@return table
function M.build(p)
	local second = pair(p.purple, p.aubergine)
	local muted = pair(p.slate, p.darkblack)
	local dim = pair(p.graphite, p.darkblack)

	local function mode(first)
		return {
			left = { first, second },
			middle = { muted },
			right = { muted, muted, muted },
		}
	end

	local normal = mode(pair(p.purple, p.lightblack))
	normal.error = { pair(p.red, p.maroon) }
	normal.warning = { pair(p.yellow, p.umber) }

	return {
		normal = normal,
		insert = mode(pair(p.green, p.pine)),
		replace = mode(pair(p.red, p.maroon)),
		visual = mode(pair(p.yellow, p.umber)),
		inactive = { left = { dim, dim }, middle = { dim }, right = { dim, dim, dim } },
		tabline = {
			left = { second },
			middle = { muted },
			right = { second },
			tabsel = { pair(p.purple, p.lightblack) },
		},
	}
end

---@param variant ZitchdogVariant?
---@return table
function M.get(variant)
	return M.build(require("zitchdog.colors").resolve(variant))
end

return M
