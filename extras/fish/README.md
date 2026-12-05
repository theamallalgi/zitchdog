## Zitchdog for fish

Both the **Grape** and **Pine** variants are available for [fish](https://fishshell.com/):

- **Grape:** [zitchdog-grape.fish](zitchdog-grape.fish)
- **Pine:** [zitchdog-pine.fish](zitchdog-pine.fish)

The theme sets syntax-highlighting and completion-pager colours. For the `.theme` files used by `fish_config`, see [extras/fish_themes](../fish_themes).

### Installation

Copy one variant to a themes directory:

```fish
mkdir -p ~/.config/fish/themes
cp zitchdog-pine.fish ~/.config/fish/themes/
```

To try it in the current shell:

```fish
source ~/.config/fish/themes/zitchdog-pine.fish
```

To load it for every new fish session, add the same `source` line to the end of `~/.config/fish/config.fish`:

```fish
source ~/.config/fish/themes/zitchdog-pine.fish
```

Use `zitchdog-grape.fish` instead if you prefer the Grape variant. If your existing `config.fish` already sets `fish_color_*` or `fish_pager_color_*` variables, keep the Zitchdog `source` line after those settings so the theme takes effect.
