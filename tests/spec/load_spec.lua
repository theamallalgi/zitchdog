-- tests/spec/load_spec.lua: unit spec

-- INFO: tests against a local nvim instance.
-- INFO: both colorschemes must load and set vim.g.colors_name. loading the same variant twice must give identical highlights
-- INFO: setup() must update the shared config. link groups must work. boolean attributes must turn on when true and stay off when false
-- INFO: ANSI cyan (terminal_color_6) must differ from ANSI blue (terminal_color_4). transparent_bg = true must remove the Normal background
-- NOTE: tests that change options run inside isolated(), which puts the options and highlights back even when the test fails.

local variants = { "grape", "pine" }

---@param name string
---@return table
local function hl(name)
	return vim.api.nvim_get_hl(0, { name = name, link = true })
end

-- runs fn, then puts the options and highlights back, even when fn fails
---@param fn fun()
local function isolated(fn)
	local config = require("zitchdog.config")
	local saved = vim.deepcopy(config.options)
	local success, err = pcall(fn)
	config.options = saved
	require("zitchdog").load()
	if not success then
		error(err, 0)
	end
end

describe("load", function()
	for _, variant in ipairs(variants) do
		it(variant .. " colorscheme loads without errors", function()
			local success, err = pcall(vim.cmd.colorscheme, "zitchdog-" .. variant)
			ok(success, tostring(err))
			eq(vim.g.colors_name, "zitchdog-" .. variant)
		end)
	end

	it("loading twice gives identical highlights", function()
		require("zitchdog").load({ variant = "grape" })
		local first = vim.api.nvim_get_hl(0, {})
		require("zitchdog").load({ variant = "grape" })
		eq(vim.api.nvim_get_hl(0, {}), first)
	end)

	it("setup() updates the shared config table", function()
		isolated(function()
			require("zitchdog").setup({ italic_comments = true })
			eq(require("zitchdog.config").options.italic_comments, true)
		end)
	end)

	it("link groups are applied (LspFloatWinNormal)", function()
		require("zitchdog").load({ variant = "grape" })
		ok(hl("LspFloatWinNormal").link, "LspFloatWinNormal ended up with no link")
	end)

	it("boolean attributes are applied and false stays off", function()
		local core = require("zitchdog.common.core")

		core.applyHighlights({
			ZitchdogAttrsOn = { bold = true, italic = true, underline = true, strikethrough = true, reverse = true },
			ZitchdogUndercurlOn = { undercurl = true },
			ZitchdogAttrsOff = {
				bold = false,
				italic = false,
				underline = false,
				undercurl = false,
				strikethrough = false,
				reverse = false,
			},
		})

		local on = hl("ZitchdogAttrsOn")
		ok(on.bold and on.italic and on.underline and on.strikethrough and on.reverse, "attributes should be set")
		ok(hl("ZitchdogUndercurlOn").undercurl, "undercurl should be set")

		local off = hl("ZitchdogAttrsOff")
		ok(
			not (off.bold or off.italic or off.underline or off.undercurl or off.strikethrough or off.reverse),
			"attributes should be off"
		)
	end)

	it("ansi cyan is not the same color as ansi blue", function()
		require("zitchdog").load({ variant = "grape" })
		ok(vim.g.terminal_color_6 ~= vim.g.terminal_color_4, "terminal_color_6 equals terminal_color_4")
	end)

	it("transparent_bg removes the Normal background", function()
		isolated(function()
			require("zitchdog").load({ variant = "grape", transparent_bg = true })
			eq(hl("Normal").bg, nil)
		end)
	end)
end)
