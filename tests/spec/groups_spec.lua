-- tests/spec/groups_spec.lua: unit spec

-- INFO: builds each palette and calls create() on every module under lua/zitchdog/groups/
-- INFO: every check runs for each variant and twice: with the default options, and with clean_mode and italic_comments on
-- INFO: every module must export create(). every plugin module must export a url starting with https://github.com/
-- INFO: no highlight group may be defined in two modules.
-- INFO: every group may only use known attributes, and every fg, bg and sp must be NONE or #rrggbb.
-- INFO: a misspelled attribute fails here

local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
local core = require("zitchdog.common.core")
local defaults = vim.deepcopy(require("zitchdog.config").options)

local allowed = {
	fg = true,
	bg = true,
	sp = true,
	link = true,
	blend = true,
	bold = true,
	italic = true,
	underline = true,
	undercurl = true,
	strikethrough = true,
	reverse = true,
	standout = true,
	nocombine = true,
}

-- the second set switches on every option that adds groups or changes how they look
local optionSets = {
	{ name = "default", options = {} },
	{ name = "clean_mode and italic_comments", options = { clean_mode = true, italic_comments = true } },
}

---@return table[] one entry per variant and option set
local function cases()
	local list = {}
	for variant in pairs(require("zitchdog.common.palette").variants) do
		for _, set in ipairs(optionSets) do
			table.insert(list, {
				variant = variant,
				label = variant .. " (" .. set.name .. ")",
				config = vim.tbl_deep_extend("force", defaults, set.options),
			})
		end
	end
	return list
end

---@return string[] module names such as "core.editor" or "plugins.oil"
local function moduleNames()
	local base = root .. "/lua/zitchdog/groups"
	local names = {}
	for _, file in ipairs(vim.fn.glob(base .. "/**/*.lua", false, true)) do
		local rel = file:sub(#base + 2, -5):gsub("/", ".")
		if rel ~= "init" then
			table.insert(names, rel)
		end
	end
	table.sort(names)
	return names
end

describe("groups", function()
	for _, case in ipairs(cases()) do
		local config = case.config
		local palette = core.createPaletteByVariant(case.variant, config)
		local pattern = core.createZitchPattern(palette)

		describe(case.label, function()
			it("every module exports create()", function()
				for _, name in ipairs(moduleNames()) do
					local mod = require("zitchdog.groups." .. name)
					eq(type(mod.create), "function", name .. " has no create()")
				end
			end)

			it("every plugin module exports a url", function()
				for _, name in ipairs(moduleNames()) do
					if name:match("^plugins%.") then
						local mod = require("zitchdog.groups." .. name)
						ok(
							type(mod.url) == "string" and mod.url:match("^https://github.com/"),
							name .. " has no valid url"
						)
					end
				end
			end)

			it("no group is defined in two modules", function()
				local owner, clashes = {}, {}
				for _, name in ipairs(moduleNames()) do
					local mod = require("zitchdog.groups." .. name)
					for group in pairs(mod.create(palette, pattern, config)) do
						if owner[group] then
							table.insert(clashes, group .. " (" .. owner[group] .. " and " .. name .. ")")
						end
						owner[group] = name
					end
				end
				table.sort(clashes)
				eq(clashes, {}, "duplicate groups")
			end)

			it("groups only use known attributes and real colors", function()
				local problems = {}
				for _, name in ipairs(moduleNames()) do
					local mod = require("zitchdog.groups." .. name)
					for group, style in pairs(mod.create(palette, pattern, config)) do
						for key, value in pairs(style) do
							if not allowed[key] then
								table.insert(
									problems,
									name .. ": " .. group .. " has unknown attribute '" .. key .. "'"
								)
							end
							if
								(key == "fg" or key == "bg" or key == "sp")
								and value ~= "NONE"
								and not tostring(value):match("^#%x%x%x%x%x%x$")
							then
								table.insert(problems, name .. ": " .. group .. "." .. key .. " = " .. tostring(value))
							end
						end
					end
				end
				table.sort(problems)
				eq(problems, {})
			end)
		end)
	end
end)
