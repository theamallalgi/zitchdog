-- lua/zitchdog/groups/init.lua: group collector

-- INFO: finds every module under groups/ (core and plugins, sorted by name) and merges what its create(palette, pattern, config) returns.
-- INFO: there is no registry: a new group module is picked up by being in the folder. on a name clash the later module wins.

local M = {}

---@param dir string
---@param prefix string
---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@param groups ZitchdogHighlights
local function collect(dir, prefix, palette, zitch_pattern, config, groups)
	local entries = {}

	for name, kind in vim.fs.dir(dir) do
		table.insert(entries, { name = name, kind = kind })
	end

	table.sort(entries, function(a, b)
		return a.name < b.name
	end)

	for _, entry in ipairs(entries) do
		local name, kind = entry.name, entry.kind

		if kind == "directory" then
			collect(dir .. "/" .. name, prefix .. name .. ".", palette, zitch_pattern, config, groups)
		elseif kind == "file" and name:sub(-4) == ".lua" and name ~= "init.lua" then
			local mod_name = prefix .. name:sub(1, -5)
			local mod = require("zitchdog.groups." .. mod_name)

			for group, highlight in pairs(mod.create(palette, zitch_pattern, config)) do
				groups[group] = highlight
			end
		end
	end
end

---@param palette ZitchdogPalette
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.setup(palette, config)
	local groups = {}
	local zitch_pattern = require("zitchdog.common.core").createZitchPattern(palette)

	local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
	collect(root, "", palette, zitch_pattern, config, groups)

	return groups
end

return M
