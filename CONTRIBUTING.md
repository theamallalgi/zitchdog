# Here, Kitty Kitty!

Zitchdog is a Neovim colorscheme with two variants, `grape` and `pine`. The load path is one pipeline:

```text
palette -> variant resolve (config overrides) -> groups (core + plugins) -> apply -> terminal colors -> ports
```

Use the table of contents of your viewer to jump to the task.

If a change may not fit the project, [open an issue](https://github.com/theamallalgi/zitchdog/issues/new/choose) before writing code.

## Issues

Open issues from the [new issue page](https://github.com/theamallalgi/zitchdog/issues/new/choose). It lists five forms. Each form sets the labels and  
the issue type, so none are added by hand.

| Form            | Use when                                      | Type    | Labels                       |
| --------------- | --------------------------------------------- | ------- | ---------------------------- |
| Bug report      | Something looks wrong or does not work        | Bug     | none                         |
| Plugin support  | You want colors for a Neovim plugin           | Task    | `nvim:plugin`, `enhancement` |
| New extra       | You want a theme for an application with none | Feature | `extras`                     |
| Update an extra | A theme already in `extras/` is wrong         | Bug     | `extras`                     |
| Question        | You want to know how something works          | none    | `question`                   |

Issues labeled `extras` are added to the milestone [extras expansion](https://github.com/theamallalgi/zitchdog/milestone/2) automatically.

### Titles

A title is lowercase and brief. It has the form `topic: description`.

| Topic                  | Use for                                                               | Example                                                  |
| ---------------------- | --------------------------------------------------------------------- | -------------------------------------------------------- |
| `nvim/<name>`          | Neovim theme: a plugin file, or an area such as `palette` or `config` | `nvim/telescope: preview background does not match pine` |
| `extras/<application>` | A theme under `extras/`                                               | `extras/ghostty: pine variant is missing`                |
| a plain word           | Anything else, such as `tests`, `docs`, `ci` or `scripts`             | `tests: snapshots differ between machines`               |

When no topic fits, write the phrase alone: `low contrast in floating windows`.

Conventional Commits apply to commit messages only. They do not apply to issue or pull request titles.  
Do not use generative AI to write or format simple issue reports.

## Setup

### Tools

| Tool                                                                              | Purpose                                            |
| --------------------------------------------------------------------------------- | -------------------------------------------------- |
| Neovim                                                                            | Runs the plugin. 0.9 or newer for `./scripts/test` |
| [stylua](https://github.com/JohnnyMorganz/StyLua) 2.5.2                           | Formats Lua (tabs, see `stylua.toml`)              |
| [luacheck](https://github.com/lunarmodules/luacheck)                              | Lints Lua (see `.luacheckrc`)                      |
| [shellcheck](https://www.shellcheck.net/)                                         | Lints the shell scripts                            |
| [lua-language-server](https://github.com/LuaLS/lua-language-server)               | Checks type annotations                            |
| [tmux](https://github.com/tmux/tmux), [rg](https://github.com/burntsushi/ripgrep) | Visual snapshots only                              |

The plugin loads on Neovim 0.8 and newer. Only the test runner needs 0.9.

### Clone and enable the hook

```sh
git clone https://github.com/<you>/zitchdog
cd zitchdog
git config core.hooksPath .githooks
```

The hook runs before every push (see: [what CI and the hook run](#what-ci-and-the-hook-run)).

### Load the colorscheme without your own config

```sh
nvim --clean -u scripts/minimal_init.lua
```

Then run `:colorscheme zitchdog-grape` or `:colorscheme zitchdog-pine`.

## Layout

```text
lua/zitchdog/
  config.lua            user options and defaults
  common/palette.lua    the color values, one table per variant
  common/core.lua       applyHighlights, terminal colors, zitch_pattern presets
  common/cterm.lua      the 256-color converter
  groups/init.lua       the loader, requires every file under groups/
  groups/core/          editor, syntax, treesitter, diagnostics, languages
  groups/plugins/       one file per plugin
extras/                 ports for other applications
scripts/  tests/        verification tooling, fixtures, snapshots
```

Two rules shape the code:

1. Group modules contain no hex values. Colors come from the palette, so user overrides reach every group.
2. There is no registry. The loader requires every `.lua` file under `groups/` and merges the results.  
   A new file is picked up without further changes.

> [!IMPORTANT]
> Remember, our aim is not to support every plugin or tool there is. Popularity alone does not justify new support.
> Keep changes focused, follow the existing structure, and use short lowercase comments only where they help.
> Read the code before changing it.

## Branches and commits

Name a branch with a commit type as the prefix, followed by a short description:

```text
feat/new-plugin-support
fix/issue-description
docs/update-readme
refactor/simplify-groups
```

Commits follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/). A commit that does not follow the format may be rejected.

```text
<type>(optional scope): <brief summary>

- optional short bullet points with context

CLOSES #X
```

The summary is brief and lowercase.

| Type       | Use                                               |
| ---------- | ------------------------------------------------- |
| `feat`     | New features, plugin support, extras or ports     |
| `fix`      | Bug fixes                                         |
| `docs`     | Documentation changes                             |
| `refactor` | Code changes that add no feature and fix no bug   |
| `test`     | Tests, fixtures and snapshots                     |
| `style`    | Formatting only, no change in behavior            |
| `ci`       | Workflows and the pre-push hook                   |
| `chore`    | Maintenance, dependencies and other project tasks |

```text
feat(nvim/groups): add support for blink.cmp
fix(pine): correct contrast in visual selection
docs(extras/kitty): update installation instructions
test(visual): re-capture snapshots
```

Messages such as `wip: working on something` or `update: fixed stuff` do not describe the change
and are therefore rejected.

## Add a plugin

Each plugin has one file in [lua/zitchdog/groups/plugins/](https://github.com/theamallalgi/zitchdog/tree/main/lua/zitchdog/groups/plugins):

```lua
local M = {}

M.url = "https://github.com/author/plugin-name"

---@param palette ZitchdogPalette
---@param zitch_pattern ZitchdogHighlights
---@param config ZitchdogConfig
---@return ZitchdogHighlights
function M.create(palette, zitch_pattern, config)
	local groups = {
		PluginNormal = { fg = palette.white, bg = config.transparent_bg and "NONE" or palette.charcoal },
		PluginBorder = { fg = palette.magenta },
		PluginTitle = { fg = palette.purple, bold = true },
		PluginMatch = zitch_pattern.PurpleBold,
	}
	return groups
end

return M
```

`M.url` must point at the plugin repository. The README plugin table is generated from it.

Steps:

1. Find the group names in the plugin docs or source.  
   Inspect them live with `:hi <Prefix><Tab>` and `:Inspect`.
2. Create `lua/zitchdog/groups/plugins/<name>.lua` in flatcase (`indentblankline.lua`, `neotree.lua`).
3. Define the groups, then run the [checks](#checks).

### Highlight attributes

A group accepts `fg`, `bg`, `sp`, `blend`, `link`, and the booleans `bold`, `italic`, `underline`,
`undercurl`, `strikethrough`, `reverse`, `standout` and `nocombine`.
The `gui = "bold,italic"` string is removed. Use booleans.

`zitch_pattern` holds presets (`Red`, `PurpleBold`, `Gray`, and others).

`groups_spec` rejects unknown keys, so a misspelled attribute fails the test.

> [!NOTE]
> `link = "OtherGroup"` makes the group an alias of another group. All other attributes on that group are ignored.
> The [Vim port](https://github.com/theamallalgi/zitchdog.vim) receives it as `highlight! link`.

### Rules

- **Use the palette, never hex literals.** User overrides (`colors`, `fg`, `bg`) only reach  
  values that go through `palette`.
- **One owner per group.** Modules merge into one table. If two files define the same group,  
  one definition is silently dropped. Search first: `rg -n '^\s*GroupName\s*=' lua`.
- **Respect `transparent_bg`.** Large background fills use  
  `config.transparent_bg and "NONE" or palette.<color>`.
- **Keep `create()` pure.** It returns a table. It does not call `nvim_set_hl` or modify globals.
- **Keep the Vim port in mind.** CI compiles the `core/` files `palette`, `editor`, `syntax`, `languages`  
  and `diagnostics` into the Vim port. They must not contain Neovim-only logic.  
  `plugins/` and `treesitter` are not ported.
- **Keep the load path light.** It runs on every `:colorscheme`.  
  Work that can happen once at require time must not happen at load time.
- **Format.** Tabs, 120 columns, enforced by stylua. Annotate with LuaLS types as shown above.

## Add a palette color

> [!NOTE]
> The odds of a new color variable being accepted are really, really low. Keep that in mind.

A group that needs a color the palette lacks requires a new palette key. A new key touches five places:

1. **`lua/zitchdog/common/palette.lua`.** Add the key to both variants, including when the value is identical.  
   `palette_spec` fails if the variants have different keys or a value is not valid hex.
2. **Same file.** Add a `---@field` line to the `ZitchdogPalette` class:

   ```lua
   ---@field partinglilac string
   ```

3. **`README.md`.** Add a row to the "Available colors and hex codes" table.
4. **`extras/colors/`.** Update the `lua`, `json` and `css` dumps for both variants.  
   Lua and JSON use the camelCase key. CSS names are lowercase (`--zitchdog-blendinggreen`).
5. **`lua/zitchdog/groups/core/palette.lua`.** Add `Zitch<Name>` (foreground)  
   and `ZitchBg<Name>` (background) for the key.

When a literal moves into the palette, keep the exact hex string, including its case.  
`verify-noop.sh` compares strings.

## Add an extra

Integrations for other applications live in [extras/](https://github.com/theamallalgi/zitchdog/tree/main/extras). Extras are written by hand.  
There is no generator. Check whether support already exists before adding one,  
since it may only need an update.

Take colors from [extras/colors/](https://github.com/theamallalgi/zitchdog/tree/main/extras/colors) or the README. Do not introduce values that are not in the palette.

Issues and pull requests about an extra carry the `extras` label.

### New integration

1. **All variants.** Implement `grape` and `pine`. A partial integration is not accepted as a new feature.
2. **File naming.** `zitchdog-<variant>.<ext>`, lowercase, inside `extras/<application>/`:

   ```sh
   extras/alacritty/zitchdog-grape.toml
   extras/kitty/zitchdog-pine.conf
   ```

3. **README.** `extras/<application>/README.md` holds the installation steps and  
   any application-specific configuration.

> [!IMPORTANT]
> Screenshots and other images are not allowed in integration READMEs.

Common rejections: one variant only, colors outside the palette, missing README.

Pull request title: `extras/<application>: add theme support`.

### Updating an integration

Fixes for outdated configs, compatibility problems, broken themes or missing variants  
do not need to cover every variant. Values must stay consistent with the official palettes.

Pull request title: `extras/<application>: <description>`.

## Checks

### Format, lint and types

```sh
stylua --check lua scripts colors tests
luacheck lua scripts colors tests
shellcheck scripts/*.sh scripts/test .githooks/*
git diff --check
```

| Command            | Verifies                                   |
| ------------------ | ------------------------------------------ |
| `stylua`           | Formatting                                 |
| `luacheck`         | No stray globals, no unused variables      |
| `shellcheck`       | Shell scripts                              |
| `git diff --check` | No trailing whitespace or conflict markers |

Type check with lua-language-server and the check-only config, which loads the Neovim runtime types:

```sh
VIMRUNTIME="$(nvim --headless +'lua io.write(vim.env.VIMRUNTIME)' +q 2>&1)" \
  lua-language-server --check . --checklevel=Hint \
  --configpath .luarc.check.json --logpath /tmp/luals-zitchdog
```

The expected result is "no problems found".

> [!NOTE]
> `.luarc.json` is the minimal editor config. Do not add `runtime.version` or `workspace.library` to it,  
> because they break editor diagnostics. The runtime library lives only in `.luarc.check.json`.

### Unit tests and load check

```sh
./scripts/test
```

This runs the specs in `tests/spec/` and requires Neovim 0.9 or newer.

Load both variants. The message list must be empty and the exit code 0:

```sh
for v in grape pine; do
  nvim --headless --clean -u scripts/minimal_init.lua \
    +"lua require('zitchdog').load({variant='$v'}); io.write(vim.fn.execute('messages'))" +qa
  echo "[$v] exit $?"
done
```

For new or changed groups, also inspect them in the real plugin or UI element.

### Color comparison

```sh
./scripts/verify-noop.sh [base-branch]
```

The script dumps every group per variant, including the values `nvim_set_hl` stored,  
and compares them with `main`.

- A pure refactor must report `IDENTICAL` for both variants.
- An intentional color change reports `DIFFERS`. Confirm that every changed line is intended  
  and include the diff in the pull request.

> [!WARNING]
> `verify-noop.sh` creates and removes `../zitchdog-verify` itself. Run it alone.  
> Do not create a worktree with that name. A stale directory is removed with  
> `git worktree remove --force ../zitchdog-verify; git worktree prune`.

### Visual snapshots

`tests/snapshots` holds a terminal screen capture per fixture in `tests/fixtures`,  
rendered with the grape variant. The required plugins install into `~/.cache/zitchdog-visual`  
and are pinned by `tests/lazy-lock.json`. The user config is not touched.

```sh
./scripts/visual-setup.sh    # once per machine, needs git, tmux, rg and network access
./scripts/verify-visual.sh   # about 15 seconds, every snapshot must report MATCH
```

An on-screen color change makes a snapshot report `CHANGED`. Re-capture the snapshot  
and read the diff before committing it. Snapshots are named `<fixture>[.<trigger>].snap`.  
A trigger opens a popup before the capture.

```sh
./scripts/snapshot.sh tests/fixtures/sample.lua
./scripts/snapshot.sh tests/fixtures/sample.md noice
```

`tests/fixtures/sample.lua` is sample input rendered into the snapshots. Do not edit it to satisfy a linter.  
luacheck skips it. For a cold cache, delete `~/.cache/zitchdog-visual` and run `visual-setup.sh` again.

### What CI and the hook run

CI runs on every push to `main` and every pull request:

- `stylua --check` and `luacheck` over `lua scripts colors tests`
- `./scripts/test`
- a headless load of both variants

A pull request does not merge while any of these fails. Visual snapshots are not part of CI.

The pre-push hook (`.githooks/pre-push`) runs in this order:

1. stylua over the same paths. If files change, the hook reformats them and stops the push.  
   Commit the result and push again.
2. luacheck.
3. `verify-noop.sh`.

The hook does not run visual snapshots.

> [!WARNING]
> `verify-noop.sh` fails on any intentional color change.  
> Push deliberate visual edits with `git push --no-verify`.  
> [Lazygit](https://github.com/jesseduffield/lazygit) users must format code before committing.

### Checks per change

| Change                   | Run                                                         |
| ------------------------ | ----------------------------------------------------------- |
| Docs only                | `git diff --check`                                          |
| A plugin or group        | format, lint, types, tests, load check, `verify-noop.sh`    |
| The palette or any color | all of the above, `verify-visual.sh`, and the palette steps |
| `extras/`                | confirm the theme applies in the target application         |

## Pull requests

The title follows the [issue title rule](#titles). Commit messages keep Conventional Commits.

```text
nvim/blinkcmp: add menu selection group
nvim/palette: add partingwhite
extras/ghostty: add theme support
tests: capture pine snapshots
fix cursorline in clean mode
```

Labels are listed in [Labels](#labels). A maintainer adds them.

A pull request includes:

- what the change does and why it is needed
- references to related issues
- before and after screenshots for visual changes
- the `verify-noop.sh` output when colors changed on purpose
- branch and commit names that follow the conventions above

Documentation changes are limited to the text affected by the contribution.  
Project assets (header images, screenshots, `docs/assets`, README presentation)  
are not modified unless the contribution concerns them.

> Pull requests may be adjusted during review to keep the implementation simple  
> and consistent with the project.

## Maintainers

A push that changes `lua/**`, `scripts/generate_vim.lua` or the workflow file triggers `sync-vim.yml`.  
It regenerates the Vim port and copies it to `theamallalgi/zitchdog.vim`. `ci.yml` and  
the pre-push hook do not trigger it. Read the workflow triggers before each push.

With `push.followTags` enabled, a plain `git push` also sends annotated tags.  
Use `git push --no-follow-tags origin main` to keep a tag local.

Suggestions are always welcome. Help me out!

> [!TIP]
> Keep it simple. Explain the problem, suggest a solution if you have one, and let me figure out the rest.

> Hoc est totum, amici!
