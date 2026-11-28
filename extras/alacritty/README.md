## Zitchdog for Alacritty

For the popular GPU-accelerated terminal emulator [Alacritty](https://github.com/alacritty/alacritty), both the **grape** and **pine** variants are available in the [extras/alacritty](https://github.com/theamallalgi/zitchdog/tree/main/extras/alacritty) directory:

- **Grape:** [zitchdog-grape.toml](https://raw.githubusercontent.com/theamallalgi/zitchdog/refs/heads/main/extras/alacritty/zitchdog-grape.toml)
- **Pine:** [zitchdog-pine.toml](https://raw.githubusercontent.com/theamallalgi/zitchdog/refs/heads/main/extras/alacritty/zitchdog-pine.toml)

### Installation

Alacritty does not have a built-in theme installation or management system. Themes are regular [TOML](https://toml.io/en/) configuration files that can be imported into your main configuration. You can either copy the contents of a theme file directly into your Alacritty configuration or, preferably, keep it as a separate file and import it.

The recommended approach is to create a `themes/` (or `colors/` etc.) directory alongside your main configuration file and place the desired theme file inside it.

Default configuration locations:

| Platform      | Configuration directory |
| ------------- | ----------------------- |
| Linux & macOS | `~/.config/alacritty/`  |
| Windows       | `%APPDATA%\alacritty\`  |

For example, your directory structure should look like this:

```text
alacritty/
├── alacritty.toml
└── themes/
    ├── zitchdog-grape.toml
    └── zitchdog-pine.toml
```

Once the theme file is in place, add it to the `import` array in your main configuration file:

```toml
# ~/.config/alacritty/alacritty.toml

import = [
  "themes/zitchdog-grape.toml"
  # "themes/zitchdog-pine.toml"
]

# Rest of your configuration...
```

> [!TIP]
> Changes to the imported theme file are picked up when Alacritty reloads its configuration.
> You can also reload the configuration manually with `Ctrl/Cmd + Shift + R`.
