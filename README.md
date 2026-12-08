<img width="1400" height="784" alt="Zitchdog" src="https://github.com/user-attachments/assets/75e2f676-1e48-4dae-bcf3-966512448e20" />

## Zitchdog

a minimal, purple-based colorscheme designed to be soothing on the eyes.
zitchdog is inspired by [daltonmenezes/aura-theme](https://github.com/daltonmenezes/aura-theme/), thoughtfully tuned for neovim and beyond,
with a clean, considered aesthetic. no ugly borders on your panels, no unsightly little inconsistencies
around the nooks and crannies. just a carefully crafted color palette that feels right.

### Theme Variants

<details open>
	<summary>Variant: <b>Grape</b></summary>
</br>

<img width="1900" height="1030" alt="Grape Variant" src="https://github.com/user-attachments/assets/c36aee75-c809-414d-9c16-7c14e0a0fbac" />

</details>

<details open>
	<summary>Variant: <b>Pine</b></summary>
	</br>

<img width="1900" height="1030" alt="Pine Variant" src="https://github.com/user-attachments/assets/041a9134-0a49-468a-a048-ecac22391b9d" />

</details>

<details>
	<summary>Some extra screenshots (see more below)</summary>
	</br>

<img width="1900" height="1030" alt="extra-a" src="https://github.com/user-attachments/assets/9ee14df8-e969-42a7-a6aa-517b920518b3" />
<img width="1900" height="1030" alt="extra-b" src="https://github.com/user-attachments/assets/8dfdac30-2aa8-4139-87ed-05609d1cdfa9" />
<img width="1900" height="1030" alt="extra-c" src="https://github.com/user-attachments/assets/adb5e4e1-2fdf-4bb1-ae3d-26be272861fe" />

</details>

### Features

- Multiple theme variants.
- Supports tons of major plugins.
- Provides [support](https://github.com/theamallalgi/zitchdog/tree/main/extras) for numerous other applications.
- Does not have an accursed light mode.

<details>
<summary>List of supported plugins</summary>
</br>

<!-- plugins:start -->

| Plugin                                                                                                    | Source                                                               |
| --------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| [github/copilot.vim](https://github.com/github/copilot.vim)                                               | [`ai`](lua/zitchdog/groups/plugins/ai.lua)                           |
| [goolord/alpha-nvim](https://github.com/goolord/alpha-nvim)                                               | [`alpha`](lua/zitchdog/groups/plugins/alpha.lua)                     |
| [saghen/blink.cmp](https://github.com/saghen/blink.cmp)                                                   | [`blinkcmp`](lua/zitchdog/groups/plugins/blinkcmp.lua)               |
| [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim)                                     | [`bufferline`](lua/zitchdog/groups/plugins/bufferline.lua)           |
| [hrsh7th/nvim-cmp](https://github.com/hrsh7th/nvim-cmp)                                                   | [`cmp`](lua/zitchdog/groups/plugins/cmp.lua)                         |
| [folke/flash.nvim](https://github.com/folke/flash.nvim)                                                   | [`flash`](lua/zitchdog/groups/plugins/flash.lua)                     |
| [lewis6991/gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)                                     | [`git`](lua/zitchdog/groups/plugins/git.lua)                         |
| [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)             | [`indentblankline`](lua/zitchdog/groups/plugins/indentblankline.lua) |
| [folke/lazy.nvim](https://github.com/folke/lazy.nvim)                                                     | [`lazy`](lua/zitchdog/groups/plugins/lazy.lua)                       |
| [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)                                 | [`lualine`](lua/zitchdog/groups/plugins/lualine.lua)                 |
| [nvim-neo-tree/neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)                             | [`neotree`](lua/zitchdog/groups/plugins/neotree.lua)                 |
| [folke/noice.nvim](https://github.com/folke/noice.nvim)                                                   | [`noice`](lua/zitchdog/groups/plugins/noice.lua)                     |
| [rcarriga/nvim-notify](https://github.com/rcarriga/nvim-notify)                                           | [`notify`](lua/zitchdog/groups/plugins/notify.lua)                   |
| [stevearc/oil.nvim](https://github.com/stevearc/oil.nvim)                                                 | [`oil`](lua/zitchdog/groups/plugins/oil.lua)                         |
| [HiPhish/rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim)                     | [`rainbow`](lua/zitchdog/groups/plugins/rainbow.lua)                 |
| [meanderingprogrammer/render-markdown.nvim](https://github.com/meanderingprogrammer/render-markdown.nvim) | [`rendermarkdown`](lua/zitchdog/groups/plugins/rendermarkdown.lua)   |
| [folke/snacks.nvim](https://github.com/folke/snacks.nvim)                                                 | [`snacks`](lua/zitchdog/groups/plugins/snacks.lua)                   |
| [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)                         | [`telescope`](lua/zitchdog/groups/plugins/telescope.lua)             |
| [folke/todo-comments.nvim](https://github.com/folke/todo-comments.nvim)                                   | [`todocomments`](lua/zitchdog/groups/plugins/todocomments.lua)       |
| [mbbill/undotree](https://github.com/mbbill/undotree)                                                     | [`undotree`](lua/zitchdog/groups/plugins/undotree.lua)               |

<!-- plugins:end -->

</details>

<details>
<summary>List of extra applications</summary>
</br>

<!-- extras:start -->

| Tool                                                                                   | Extra                                    |
| -------------------------------------------------------------------------------------- | ---------------------------------------- |
| [Alacritty](https://github.com/alacritty/alacritty)                                    | [extras/alacritty](extras/alacritty)     |
| Color tables (Lua, JSON, CSS)                                                          | [extras/colors](extras/colors)           |
| [Eza](https://github.com/eza-community/eza)                                            | [extras/eza](extras/eza)                 |
| [Fish](https://fishshell.com/docs/current/index.html)                                  | [extras/fish](extras/fish)               |
| [Fish Themes](https://fishshell.com/docs/current/interactive.html#syntax-highlighting) | [extras/fish_themes](extras/fish_themes) |
| [Fzf](https://github.com/junegunn/fzf)                                                 | [extras/fzf](extras/fzf)                 |
| [Ghostty](https://github.com/ghostty-org/ghostty)                                      | [extras/ghostty](extras/ghostty)         |
| [Kitty](https://sw.kovidgoyal.net/kitty/conf.html)                                     | [extras/kitty](extras/kitty)             |
| [Lazygit](https://github.com/jesseduffield/lazygit)                                    | [extras/lazygit](extras/lazygit)         |

<!-- extras:end -->

</details>

### Requirements

- Neovim: Version >= 0.8.0
- Patched Nerd Font(s) for glyph support (for extras)

## Installation

Using `vim.pack`

```lua
-- vim.pack (Neovim 0.12+)
vim.pack.add({
  { src = "https://github.com/theamallalgi/zitchdog" },
})
```

Using [folke/lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "theamallalgi/zitchdog",
  lazy = false,
  priority = 1000,
}
```

Using [wbthomason/packer.nvim](https://github.com/wbthomason/packer.nvim)

```vim
use "theamallalgi/zitchdog"
```

Using [junegunn/vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug "theamallalgi/zitchdog"
```

## Usage

Currently there are 2 available variants - `zitchdog-grape`, `zitchdog-pine`

`require("zitchdog")` loads `lua/zitchdog/init.lua`, the module's entrypoint. It exposes two functions:

- `setup(opts)` merges your table into the config defaults using `vim.tbl_deep_extend("force", ...)`.  
  It only updates config in memory, it does not touch the editor.
- `load(opts)` is what actually applies the colorscheme. If `opts` is passed, it calls `setup(opts)`  
  internally first, then builds the palette for the configured variant and sets every highlight group.

So `load({ variant = "pine" })` is really `setup({ variant = "pine" })` followed by `load()`.  
Calling `load()` alone just applies whatever is currently sitting in config, either  
the hardcoded defaults or whatever a prior setup() left behind.

> [!NOTE]
> If you're loading zitchdog via `colorscheme zitchdog-<variant>` instead of calling `load()` directly,
> call `setup()` with your config before that command runs. The `colors/` files just call `load()`
> with a hardcoded variant and nothing else, so anything you want applied has to already be in config by then.

Set the Colorscheme in your `init.lua` file or a specific plugin file etc.

```lua
-- To load the default theme (grape)
require("zitchdog").load()

-- To load a specific theme
require("zitchdog").load({ variant = "pine" })
```

### Further Configuration

```lua
-- Default configuration
require("zitchdog").setup({
  variant = "grape", -- "grape" | "pine": the default colorscheme variant
  transparent_bg = false, -- boolean: toggles a transparent background
  disable_cursorline = true, -- boolean: hides CursorLine highlight by matching it to bg
  italic_comments = false, -- boolean: toggles italic comments
  clean_mode = false, -- boolean: toggles the opinionated clean look
  fg = nil, -- string?: override the base foreground (defaults to the variant's white)
  bg = nil, -- string?: override the base background (defaults to the variant's black; ignored when transparent_bg = true)
  colors = {}, -- table<string, string>: override any specific palette color, e.g. { red = "#ff0000", purple = "#a277ff" }
})

-- To change the theme, you can use the `variant` option:
require("zitchdog").setup({
  variant = "pine",
})

-- Or load the theme directly:
require("zitchdog").load({ variant = "pine" })
```

Some plugins need extra configuration to work with **zitchdog**.

<details open>
	<summary>Click here for more information</summary>

#### 1. Get proper colors in [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)

```lua
-- your lualine config file?
require('lualine').setup {
  options = {
    -- rest of your lualine config
    theme = 'auto', -- or 'zitchdog-grape/pine'
    -- rest of your lualine config
  }
}
```

#### 2. Get proper colors in [itchyny/lightline.vim](https://github.com/itchyny/lightline.vim)

```lua
-- your lightline config file?
-- rest of your config...
config = function()
	vim.g.lightline = {
		colorscheme = "zitchdog", -- zitchdog_pine/zitchdog_grape
		-- zitchdog_pine/zitchdog_grape -- snake_case, not kebab!
		-- rest of your config...
	}
end
-- rest of your config...
```

#### 3. Get proper colors in [utilyre/barbecue.nvim](https://github.com/utilyre/barbecue.nvim)

```lua
-- your barbecue config file?
require('barbecue').setup {
  -- rest of your barbecue config
  theme = 'auto', -- or 'zitchdog-grape/pine'
  -- rest of your barbecue config
	-- note: make sure barbeque loads after the colorscheme!
}
```

</details>

### Palette API

You can read the active variant's palette through `require("zitchdog.colors")` and use it to
define your own highlight groups, for example to style third-party plugins like `bufferline.nvim` or `tabby.nvim`.

```lua
local palette = require("zitchdog.colors").setup()
vim.api.nvim_set_hl(0, "CustomHighlight", { fg = palette.purple, bg = palette.amethyst })
```

- `setup(opts)` returns a copy of the palette of the currently active variant,  
  including any `fg`, `bg` and `colors` overrides from your config.  
  Editing the returned table does not affect the colorscheme.
- `opts.variant` is optional and reads a specific variant regardless of the active one,  
  e.g. `setup({ variant = "pine" })`.
- `get(opts)` is an alias of `setup(opts)`.

> [!NOTE]
> The palette is a snapshot taken when you call it, and loading a colorscheme clears custom highlight groups.
> Define your groups inside a `ColorScheme` autocmd so they follow variant switches:

```lua
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "zitchdog-*",
  callback = function()
    local p = require("zitchdog.colors").setup()
    vim.api.nvim_set_hl(0, "CustomHighlight", { fg = p.purple, bg = p.amethyst })
  end,
})
```

![Palette](https://github.com/theamallalgi/zitchdog/blob/main/docs/assets/palette.svg?raw=true)

#### To see every available color and its value for the active variant, run:

```vim
:lua print(vim.inspect(require("zitchdog.colors").setup()))
```

<details>
<summary>Available colors and hex codes</summary>
</br>

| Name            | Grape     | Pine      |
| --------------- | --------- | --------- |
| `purple`        | `#8543e4` | `#9c467d` |
| `green`         | `#46cda8` | `#428c49` |
| `orange`        | `#e39069` | `#c96d06` |
| `coral`         | `#e4465d` | `#e4462f` |
| `cyan`          | `#17c5cb` | `#188e5c` |
| `red`           | `#e4384c` | `#ff4939` |
| `pink`          | `#d95be2` | `#da5b64` |
| `white`         | `#db94e3` | `#b996a8` |
| `gray`          | `#513b50` | `#3c2c46` |
| `ash`           | `#191324` | `#191219` |
| `black`         | `#0d0910` | `#070508` |
| `darkblack`     | `#0b080e` | `#000000` |
| `magenta`       | `#8443e4` | `#9c2b66` |
| `yellow`        | `#e09066` | `#b07c12` |
| `mauve`         | `#281a42` | `#281b24` |
| `blue`          | `#64aae2` | `#69689b` |
| `charcoal`      | `#0d0910` | `#0a070b` |
| `slate`         | `#542a91` | `#633f52` |
| `graphite`      | `#272045` | `#272045` |
| `lilac`         | `#5a3c8d` | `#8e273e` |
| `amethyst`      | `#201638` | `#201520` |
| `aubergine`     | `#150f25` | `#12080d` |
| `ebony`         | `#09080e` | `#0a090f` |
| `maroon`        | `#481219` | `#3f0002` |
| `pine`          | `#0b1618` | `#0a1613` |
| `indigo`        | `#212f4a` | `#212e27` |
| `umber`         | `#331b17` | `#321c12` |
| `clay`          | `#331016` | `#462809` |
| `mulberry`      | `#2e1d46` | `#2d1e26` |
| `teal`          | `#08313f` | `#083122` |
| `lightblack`    | `#100d17` | `#150a16` |
| `partingwhite`  | `#c0c9c3` | `#c0c9c3` |
| `partingblue`   | `#051177` | `#051177` |
| `partinglilac`  | `#5f3c81` | `#5f3c81` |
| `blendingGreen` | `#091511` | `#091511` |
| `blendingBlue`  | `#121429` | `#121429` |
| `blendingRed`   | `#240d12` | `#240d12` |

These are the base values. Overrides from `colors`, `fg` and `bg` in your config are applied on top of them.

</details>

### Gallery

<details open>
	<summary>Some screenshots of the `Grape` variant</summary>
	</br>

<img width="1900" height="1030" alt="err-grape" src="https://github.com/user-attachments/assets/e8296fd3-42fa-4928-a88d-d47d80b7beda" />
<img width="1900" height="1030" alt="netrw-grape" src="https://github.com/user-attachments/assets/de68e3b8-b783-49df-bb27-1118f4e549be" />
<img width="1900" height="1030" alt="sel-grape" src="https://github.com/user-attachments/assets/edc22cef-97fc-4477-9a17-fc1bc80458e2" />
<img width="1900" height="1030" alt="tel-grape" src="https://github.com/user-attachments/assets/25e5c6a0-b54c-4424-a867-cff9031bd87f" />

</details>

<details open>
	<summary>Some screenshots of the `Pine` variant</summary>
	</br>

<img width="1900" height="1030" alt="err-pine" src="https://github.com/user-attachments/assets/be3c4f0c-8d53-492f-8937-a908c77377ce" />
<img width="1900" height="1030" alt="netrw-pine" src="https://github.com/user-attachments/assets/3787ae67-1337-44bc-a75e-62712bcaa878" />
<img width="1900" height="1030" alt="sel-pine" src="https://github.com/user-attachments/assets/7ca8b02a-f9d3-4d31-9f0a-9e62af82af8a" />
<img width="1900" height="1030" alt="tel-pine" src="https://github.com/user-attachments/assets/e4b47deb-717c-4b9d-9fe3-7a99c9d88e0d" />

</details>

> [!NOTE]
> 🦑 more cool stuff is on the way, see ya soon!
