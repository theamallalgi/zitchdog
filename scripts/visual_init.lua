-- scripts/visual_init.lua: visual snapshot

-- INFO: init for the visual snapshots. plugins are installed by scripts/visual-setup.sh
-- INFO: into an isolated root (see scripts/visual-env.sh). nothing is cloned here:
-- INFO: a blocking clone before the first draw is what blanked the snapshots.
-- INFO: it loads the theme, then the plugins, then reads ZITCHDOG_TRIGGER to open a popup:
-- INFO: telescope opens find_files, noice opens a command line,
-- INFO: alpha opens the dashboard, blink types con in insert mode to open the completion menu.

local script_path = debug.getinfo(1, "S").source:sub(2)
local repo_root = vim.fn.fnamemodify(script_path, ":p:h:h")
vim.opt.rtp:prepend(repo_root)

vim.o.termguicolors = true
vim.o.background = "dark"
require("zitchdog").load({ variant = "grape" })

-- Plugin setup happens after the theme is already loaded and
-- fully independent of it.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	io.stderr:write("visual_init: lazy.nvim not found, run scripts/visual-setup.sh first\n")
	vim.cmd("cquit 2")
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
	{ "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
	{
		"folke/noice.nvim",
		dependencies = { "MunifTanjim/nui.nvim" },
		event = "VeryLazy",
		-- lazy.nvim only calls setup() when opts is set, and noice creates :Noice there.
		opts = {},
	},
	{ "folke/flash.nvim" },
	{ "nvim-neo-tree/neo-tree.nvim", dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" } },
	{ "lewis6991/gitsigns.nvim", opts = {} },
	{
		"saghen/blink.cmp",
		version = "*",
		-- The Lua matcher needs no pre-built binary, so nothing is downloaded at run time.
		opts = { fuzzy = { implementation = "lua" } },
	},
	{ "MeanderingProgrammer/render-markdown.nvim", opts = {} },
	{ "mbbill/undotree" },
	{ "rcarriga/nvim-notify" },
	{ "goolord/alpha-nvim" },
	{
		"nvim-lualine/lualine.nvim",
		-- A fixed lualine_b keeps the git branch out of the snapshots.
		opts = {
			sections = {
				lualine_b = {
					function()
						return "branch"
					end,
				},
			},
		},
	},
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
}, {
	root = vim.fn.stdpath("data") .. "/lazy",
	lockfile = repo_root .. "/tests/lazy-lock.json",
	install = { missing = false },
	checker = { enabled = false },
	change_detection = { enabled = false },
})

-- Trigger UI-popup plugins based on an env var, so fixture files
-- can request the right popup without editing this file every time.
local trigger = vim.env.ZITCHDOG_TRIGGER
if trigger == "telescope" then
	vim.defer_fn(function()
		require("telescope.builtin").find_files({
			cwd = repo_root .. "/tests/fixtures",
			find_command = { "rg", "--files", "--color", "never", "--sort", "path" },
		})
	end, 200)
elseif trigger == "noice" then
	vim.defer_fn(function()
		-- :Noice exists once noice.setup() has run (VeryLazy), and the UI is attached by then.
		-- An open cmdline popup is deterministic, the :Noice history view shows timestamps.
		vim.wait(2000, function()
			return vim.fn.exists(":Noice") == 2
		end, 20)
		vim.api.nvim_feedkeys(":echo 'zitchdog'", "n", false)
	end, 200)
elseif trigger == "alpha" then
	vim.cmd("enew")
elseif trigger == "blink" then
	vim.defer_fn(function()
		vim.cmd("startinsert")
		vim.api.nvim_feedkeys("con", "n", false)
	end, 200)
end
