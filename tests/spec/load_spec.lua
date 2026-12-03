local variants = { "grape", "pine" }

---@param name string
---@return table
local function hl(name)
	return vim.api.nvim_get_hl(0, { name = name, link = true })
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
		require("zitchdog").setup({ italic_comments = true })
		eq(require("zitchdog.config").options.italic_comments, true)
		require("zitchdog").setup({ italic_comments = false })
	end)

	it("link groups are applied (LspFloatWinNormal)", function()
		require("zitchdog").load({ variant = "grape" })
		ok(hl("LspFloatWinNormal").link, "LspFloatWinNormal ended up with no link")
	end)

	it("explicit false overrides gui attributes", function()
		local core = require("zitchdog.common.core")

		core.applyHighlights({
			ZitchdogExplicitFalse = {
				gui = "bold,italic,underline,undercurl,strikethrough,inverse",
				bold = false,
				italic = false,
				underline = false,
				undercurl = false,
				strikethrough = false,
				reverse = false,
			},
		})

		local styles = hl("ZitchdogExplicitFalse")

		ok(not styles.bold, "bold should be false")
		ok(not styles.italic, "italic should be false")
		ok(not styles.underline, "underline should be false")
		ok(not styles.undercurl, "undercurl should be false")
		ok(not styles.strikethrough, "strikethrough should be false")
		ok(not styles.reverse, "reverse should be false")
	end)

	it("ansi cyan is not the same color as ansi blue", function()
		require("zitchdog").load({ variant = "grape" })
		ok(vim.g.terminal_color_6 ~= vim.g.terminal_color_4, "terminal_color_6 equals terminal_color_4")
	end)

	it("transparent_bg removes the Normal background", function()
		require("zitchdog").load({ variant = "grape", transparent_bg = true })
		eq(hl("Normal").bg, nil)
		require("zitchdog").load({ transparent_bg = false })
	end)
end)
