-- scripts/dump_groups.lua: comparison helper

-- INFO: writes every highlight group of one variant to a sorted text file,
-- INFO: first as the theme defines it, then after `resolved` as Neovim actually stored it.

local legacyWords = {
	bold = "bold",
	italic = "italic",
	underline = "underline",
	undercurl = "undercurl",
	strikethrough = "strikethrough",
	reverse = "inverse",
}

-- INFO: expands the legacy `gui = "..."` string into boolean attributes, so a tree that
-- INFO: still uses it and a tree that does not dump the same table.
---@param hl table
---@return table
local function normalize(hl)
	local out = {}
	for k, v in pairs(hl) do
		if k ~= "gui" then
			out[k] = v
		end
	end
	if hl.gui then
		for attr, word in pairs(legacyWords) do
			if out[attr] == nil and hl.gui:find(word) then
				out[attr] = true
			end
		end
	end
	return out
end

---@param name string
---@param hl table
---@return string
local function formatLine(name, hl)
	local keys = {}
	for k in pairs(hl) do
		table.insert(keys, k)
	end
	table.sort(keys)

	local parts = {}
	for _, k in ipairs(keys) do
		local v = hl[k]
		table.insert(
			parts,
			string.format(
				"%s=%s",
				k,
				type(v) == "table" and vim.inspect(v, { newline = " ", indent = "" }) or tostring(v)
			)
		)
	end

	return string.format("%s { %s }", name, table.concat(parts, ", "))
end

return function(variant, outpath)
	local config = require("zitchdog.config").options
	local core = require("zitchdog.common.core")
	local palette = core.createPaletteByVariant(variant, config)
	local groups = require("zitchdog.groups").setup(palette, config)

	local names = {}
	for name in pairs(groups) do
		table.insert(names, name)
	end
	table.sort(names)

	local lines = {}
	for _, name in ipairs(names) do
		table.insert(lines, formatLine(name, normalize(groups[name])))
	end

	-- INFO: what nvim actually stores after applyHighlights
	core.applyHighlights(groups)
	table.insert(lines, "--- resolved ---")
	for _, name in ipairs(names) do
		table.insert(lines, formatLine(name, vim.api.nvim_get_hl(0, { name = name })))
	end

	local f = assert(io.open(outpath, "w"))
	f:write(table.concat(lines, "\n"), "\n")
	f:close()
end
