# Developers! Developers! Developers!

Thank you for considering contributing to **Zitchdog**. Bug fixes, plugin support, extras/ports for other tools, documentation improvements, and suggestions are welcome. The goal is to keep Zitchdog simple, consistent, and lightweight.

## 1. Getting Started

1. Fork the repository and clone it.
2. Enable the repo hooks: `git config core.hooksPath .githooks`
3. Create a branch following the [naming conventions](#21-branch-naming).
4. Make your changes and [test them](#5-testing-and-quality-checks).
5. Commit using [Conventional Commits](#22-commit-messages).
6. Push your branch and open a Pull Request.

**Tools:** Neovim, [stylua](https://github.com/JohnnyMorganz/StyLua), [luacheck](https://github.com/lunarmodules/luacheck), and `tmux` and `rg` (visual snapshots only).

> [!TIP]
> If you are unsure whether an idea fits the project, [open an issue](https://github.com/theamallalgi/zitchdog/issues/new/choose) first and discuss it before implementing it.

## 2. Branching and Commits

### 2.1 Branch Naming

Use a valid Conventional Commit type as the branch prefix. Keep it brief and descriptive.

```text
feat/new-plugin-support
fix/issue-description
docs/update-readme
refactor/simplify-groups
chore/update-dependencies
```

### 2.2 Commit Messages

We use **[conventional commits](https://www.conventionalcommits.org/en/v1.0.0/)**. Commits that do not follow this format might not be accepted.

```text
<type>(optional scope): <brief summary>

- optional short bullet points with context

CLOSES #X
```

The summary must be brief, meaningful, and **written in lowercase**.

### 2.3 Commit Types

| Type       | Usage                                              |
| ---------- | -------------------------------------------------- |
| `feat`     | New features, plugin support, or extras/ports      |
| `fix`      | Bug fixes                                          |
| `docs`     | Documentation changes                              |
| `refactor` | Code changes that do not add features or fix bugs  |
| `chore`    | Maintenance, dependencies, and other project tasks |

### 2.4 Examples

```text
feat(nvim/groups): add support for blink.cmp
fix(pine): correct contrast in visual selection
docs(extras/rex): update installation instructions
refactor: simplify palette table
feat(extras/ghostty): add pine variant support
```

**Avoid vague messages** such as `wip: working on something` or `update: fixed stuff`.
Describe the actual change.

## 3. Issues and Suggestions

Issues do not need a formal writing style. Explain the problem or idea in your own words, with a brief title that says what it is about.

- telescope preview background does not match pine variant
- add support for noice.nvim
- low contrast in floating windows

> Please do not overthink the wording.
> You are a human communicating an idea to other humans, and natural language is enough.
> The use of **Generative AI** to write or format simple issue reports is discouraged.

## 4. Code and Project Guidelines

Keep contributions simple, focused, and consistent with the project.

- Follow existing structure and conventions.
- Use brief, lowercase comments when necessary.
- Avoid unnecessary abstractions and complexity.
- Keep changes focused; avoid unrelated modifications.
- Prefer simple solutions that follow the Unix philosophy.
- Popularity alone does not justify adding plugin or tool support.
- Finally, and perhaps most importantly: **READ THE CODE**.

> [!IMPORTANT]
> Zitchdog aims to remain lightweight and straightforward,  
> not a collection of support files for every possible plugin or tool.  
> Please keep this philosophy in mind when contributing.

### 4.1 Project Layout

```text
lua/zitchdog/
  config.lua          user options and defaults
  common/palette.lua  the color values, one table per variant
  common/core.lua     palette resolution, applyHighlights, zitch_pattern presets
  groups/init.lua     loader, requires every other file in groups/
  groups/core/        editor, syntax, treesitter, diagnostics, languages
  groups/plugins/     one file per plugin
extras/               ports for other applications
scripts/  tests/      verification tooling, fixtures, snapshots
```

### 4.2 Plugin Support (for Neovim/Vim)

Each plugin gets one file in [lua/zitchdog/groups/plugins/](https://github.com/theamallalgi/zitchdog/tree/main/lua/zitchdog/groups/plugins). A module looks like this:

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

**Steps**

1. Find the group names in the plugin's docs or source, or inspect them live with `:hi <Prefix><Tab>` and `:Inspect`.
2. Create `lua/zitchdog/groups/plugins/<name>.lua` in flatcase (`indentblankline.lua`, `neotree.lua`).
3. That is all. There is no registry: the loader requires every `.lua` file under `groups/` and merges the results.

**Highlight attributes**

`fg`, `bg`, `sp`, `bold`, `italic`, `underline`, `undercurl`, `strikethrough`, `reverse`, `standout`, `nocombine`, `blend`, `link`. The legacy `gui = "bold"` string is also accepted, and `zitch_pattern` holds ready-made presets (`Red`, `PurpleBold`, `Gray`, ...).

> [!NOTE]
> `link = "OtherGroup"` makes the group an alias of another one, and every other attribute on that group is ignored. The Vim port gets it as `highlight! link`.

**Rules**

- **Use the palette, never hex literals.** User overrides (`colors`, `fg`, `bg`) only reach what goes through `palette`.
- **Palette names are not hues.** `cyan` is green in pine, and `lilac` is red. Check both variants, and match what similar groups in `core/editor.lua` do for the same role.
- **One owner per group.** Modules merge into a single table and file order is not guaranteed. Search the repo before defining a group, and never redefine one that another file owns.
- **Respect `transparent_bg`.** Large background fills must use `config.transparent_bg and "NONE" or palette.<color>`.
- **Stay pure.** `create()` only returns a table. Do not call `nvim_set_hl` or touch globals.
- **Watch the Vim port.** `core/` files `palette`, `editor`, `syntax`, `languages` and `diagnostics` are also compiled into the Vim port by CI. Keep them free of Neovim-only logic. `plugins/` and `treesitter` are not ported.
- **Format:** tabs, 120 columns, enforced by `stylua`. Annotate with LuaLS types as shown above.

### 4.3 Extras and Ports

New integrations for other applications belong under [extras/](https://github.com/theamallalgi/zitchdog/tree/main/extras). Extras are hand-written, there is no generator. Before adding one, check whether support already exists, as it may only need updating.

Take colors from [extras/colors/](https://github.com/theamallalgi/zitchdog/tree/main/extras/colors) or the README. Do not invent values.

#### 4.3.1 New Integrations

1. **All variants.** Implement every variant, currently `Grape` and `Pine`. Partial implementations will not be accepted as new feature contributions.
2. **File naming.** `zitchdog-<variant>.<ext>`, all lowercase, inside `extras/<application>/`.
   ```sh
   extras/alacritty/zitchdog-grape.toml
   extras/kitty/zitchdog-pine.conf
   ```
3. **README.** Every integration needs an `extras/<application>/README.md` with installation steps and any application-specific configuration.

> [!IMPORTANT]
> Screenshots and other images are **not allowed** in integration READMEs.

**Common mistakes:** one variant only, colors that are not in the palette, a missing README.

**Pull Request title:** `feat(extras): add <application> theme support`

#### 4.3.2 Updating Existing Integrations

Fixes for outdated configs, compatibility issues, broken themes, or missing variants are welcome and do not need to cover every variant. Changes must stay consistent with the official palettes.

**Pull Request title:** `fix(extras/<application>): <description>`

## 5. Testing and Quality Checks

> Properly test your changes before pushing them.

### 5.1 Commands

```sh
stylua lua/ scripts/ colors/ tests/ && luacheck lua/ --globals vim # format and lint (same as CI)
./scripts/test                                                     # unit tests (needs Neovim 0.9 or newer)
./scripts/verify-noop.sh [base-branch]                             # dump groups per variant and diff against main
./scripts/visual-setup.sh                                          # once per machine, installs the snapshot plugins
./scripts/verify-visual.sh                                         # re-render tests/fixtures and diff against tests/snapshots
./scripts/snapshot.sh tests/fixtures/sample.lua                    # re-capture one snapshot
```

### 5.2 What to Check

- Load both variants: `nvim --clean -u scripts/minimal_init.lua`, then `:colorscheme zitchdog-pine`.
- Confirm new or changed groups render correctly in the real plugin or UI element.
- **Pure refactors** must report `IDENTICAL` from `verify-noop.sh` for every variant.
- **Intentional color changes** report `DIFFERS`. That is expected. Paste the diff into your PR, and re-capture the affected snapshots ([5.3](#53-visual-snapshots)).
- For `extras/`, confirm the theme applies in the target application.

### 5.3 Visual Snapshots

`tests/snapshots` holds a terminal screen capture for each fixture in `tests/fixtures`, rendered with the grape variant. The plugins they need are installed into `~/.cache/zitchdog-visual` and pinned by `tests/lazy-lock.json`, so your own Neovim config is never touched.

```sh
./scripts/visual-setup.sh    # once per machine, needs git, tmux, rg and network access
./scripts/verify-visual.sh   # takes about 15 seconds, every snapshot must report MATCH
```

Snapshots are named `<fixture>[.<trigger>].snap`. A trigger opens a popup before the capture (`telescope`, `noice`):

```sh
./scripts/snapshot.sh tests/fixtures/sample.lua
./scripts/snapshot.sh tests/fixtures/sample.md noice
```

Intentional color changes make `verify-visual.sh` report `CHANGED`. Re-capture the affected snapshots and read the diff before committing them. To start from a clean cache, delete `~/.cache/zitchdog-visual` and run `visual-setup.sh` again.

### 5.4 CI and Pre-push Hook

CI runs on every push to `main` and every Pull Request: `stylua --check` on `lua/ scripts/ colors/ tests/`, `luacheck lua/ --globals vim`, `./scripts/test`, and a headless load of both variants. A Pull Request will not merge if any of them fails. The visual snapshots are not part of CI.

The pre-push hook (`.githooks/pre-push`) runs `stylua` over `lua/ scripts/ colors/ tests/`, auto-fixes formatting and blocks the push so you can re-commit, then runs `verify-noop.sh`. It does not run the visual snapshots.

> [!WARNING]
> `verify-noop.sh` fails on any intentional color change. For deliberate visual edits, push with `git push --no-verify`.
> [Lazygit](https://github.com/jesseduffield/lazygit) users, format your code before committing.

## 6. Project Assets and Documentation

Do not modify or replace existing project assets unless your contribution specifically concerns them. This includes header images, screenshots, `docs/assets`, and README presentation.

**If documentation needs updating because of your contribution, modify only the relevant documentation** (text only).

## 7. Pull Requests

- Explain what the change does and why it is needed.
- Reference related issues when applicable.
- Include before/after screenshots for visual changes.
- Include the `verify-noop.sh` output when colors changed on purpose.
- Follow the branch and commit conventions described above.

> Pull Requests may be adjusted during review to keep the implementation simple and consistent with the project.

## 8. Final Notes

Suggestions are always welcome. Help me out!

> [!NOTE]
> Keep it simple. Explain the problem, suggest a solution if you have one, and let me figure out the rest.  
> And make sure to read [Section 4: Code and Project Guidelines](#4-code-and-project-guidelines) before making any changes.

> Hoc est totum, amici!
