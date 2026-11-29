## Zitchdog for Kitty

For the GPU-accelerated terminal emulator [Kitty](https://github.com/kovidgoyal/kitty), both the **grape** and **pine** variants are available in the [extras/kitty](https://github.com/theamallalgi/zitchdog/tree/main/extras/kitty) directory:

- **Grape:** [zitchdog-grape.conf](https://raw.githubusercontent.com/theamallalgi/zitchdog/refs/heads/main/extras/kitty/zitchdog-grape.conf)
- **Pine:** [zitchdog-pine.conf](https://raw.githubusercontent.com/theamallalgi/zitchdog/refs/heads/main/extras/kitty/zitchdog-pine.conf)

### Installation

Kitty supports loading color schemes through its `include` directive. Themes are regular configuration files that can be imported into your main Kitty configuration. You can either copy the contents of a theme file directly into your Kitty configuration or, preferably, keep it as a separate file and import it.

The recommended approach is to create a `themes/` (or `colors/` etc.) directory alongside your main configuration file and place the desired theme file inside it.

Default configuration locations:

| Platform      | Configuration directory |
| ------------- | ----------------------- |
| Linux & macOS | `~/.config/kitty/`      |
| Windows       | `%LOCALAPPDATA%\kitty\` |

For example, your directory structure should look like this:

```text
kitty/
├── kitty.conf
└── themes/
    ├── zitchdog-grape.conf
    └── zitchdog-pine.conf
```

Once the theme file is in place, add it to your main configuration file using the `include` directive:

```conf
# ~/.config/kitty/kitty.conf

include themes/zitchdog-grape.conf
# include themes/zitchdog-pine.conf

# rest of your kitty config...
```

> [!TIP]
> Changes to the imported theme file are picked up when Kitty reloads its configuration.
> You can also reload the configuration manually with `Ctrl/Cmd + Shift + F5`
