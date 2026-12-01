# Developers! Developers! Developers!

Thank you for considering contributing to **Zitchdog**. Bug fixes, plugin support, extras/ports for other tools, documentation improvements, and suggestions are welcome. The goal is to keep Zitchdog simple, consistent, and lightweight.

## 1. Getting Started

1. Fork the repository.
2. Create a new branch following the naming conventions described [below](#21-branch-naming).
3. Make your changes.
4. Properly test your changes.
5. Commit using [Conventional Commits](#22-commit-messages).
6. Push your branch and open a Pull Request.

> [!TIP]
> If you are unsure whether an idea fits the project, [open an issue](https://github.com/theamallalgi/zitchdog/issues/new/choose) first and discuss it before implementing it.

## 2. Branching and Commits

### 2.1 Branch Naming

Branch names should follow the same conventional style used for commits.
Use a valid Conventional Commit type as the branch prefix.

```text
feat/new-plugin-support
fix/issue-description
docs/update-readme
refactor/simplify-groups
chore/update-dependencies
```

> Keep branch names brief and descriptive.

### 2.2 Commit Messages

We use **[conventional commits](https://www.conventionalcommits.org/en/v1.0.0/)**. Commits that do not follow this format might not be accepted.

**Format:**

```text
<type>(optional scope): <brief summary>
```

The summary should be brief, clear, meaningful, and **written in lowercase**.

An optional commit body can provide additional context using short bullet points:

```text
<type>(optional scope): <brief summary>

- describe the first change
- describe the second change

CLOSES #X
```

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

With a commit body:

```text
fix(grape): correct low contrast in floating windows

- background and border colors were too close in value
- adjusted border color for better separation

CLOSES #14
```

**Avoid vague messages:**

```text
wip: working on something
update: fixed stuff
feat: new feature added
```

> Commit messages should describe the actual change rather than using vague descriptions.

## 3. Issues and Suggestions

Issues and suggestions do not need to follow a formal writing style. Explain the problem or idea naturally, in your own words.

Keep titles brief, simple, and descriptive. Someone should understand what the issue is about just by reading its title.

Following Conventional Commit naming conventions is encouraged for consistency, but not required.

**Examples:**

- telescope preview background does not match pine variant
- add support for noice.nvim
- fix(nvim): duplicate highlight group keys in `groups/editor.lua`
- low contrast in floating windows

> Please do not overthink the wording.
> You are a human communicating an idea to other humans, and natural language is enough.
> The use of **Generative AI** to write or format simple issue reports is discouraged.
> There is no need to use AI for something as simple as explaining a bug or suggesting an idea.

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

### 4.1 Plugin Support (for Neovim/Vim)

If the plugin does not already have a highlight group file under [lua/zitchdog/group/plugins/](https://github.com/theamallalgi/zitchdog/tree/main/lua/zitchdog/groups/plugins):

1. Follow the structure of an existing file, such as `telescope.lua` or `gitsigns.lua`.
2. Match the naming and file conventions already used in that folder (flatcase: lowercase, no space or special chars).

<<<<<<< HEAD
New ports for other applications and tools go under [zitchdog/extras](https://github.com/theamallalgi/zitchdog/tree/main/extras). Before adding a new integration, check whether support already exists. Existing integrations may need updating rather than creating a new one.

#### The Color Palette

Refer to the [README.md](https://github.com/theamallalgi/zitchdog/blob/main/README.md) or the [extras/colors](link) section for the individual color values.

#### New Integrations

Follow these guidelines when adding support for a new application:

1. **All variants:** All available color variants must be implemented, currently `Grape` and `Pine`.
   Partial implementations will not be accepted as new feature contributions.
2. **File naming convention:** Theme files must follow the `zitchdog-<variant>.<ext>` naming convention.
   For example, `zitchdog-pine.toml` or `zitchdog-grape.toml` (all lowercase).
3. **README:** Every integration must include a `README.md` containing installation and configuration instructions.
   This is mandatory. Screenshots and other images are not allowed.
   The README must document the installation steps, and any application-specific configuration required to use the theme.

**Pull request title:** Keep it simple and follow this convention:

```text
feat(extras): add <application> theme support
```

For example: `feat(extras): add alacritty theme support`

#### Updating Existing Integrations

Existing integrations may be updated independently of the all-variants requirement above.

Contributions addressing outdated configurations, compatibility issues, broken themes, or missing variants are welcome. There is no requirement to implement every variant when submitting a fix for an existing integration. However, any changes must maintain consistency with the official Zitchdog palettes and existing project conventions.

**Pull request title:** Keep it simple and follow this convention:

```text
fix(extras/<application>): <description>
```

For example: `fix(extras/tmux): add status bar support`
=======

### 4.2 Extras and Ports

> > > > > > > a675264 (docs: simplify documentation for contributors)

New integrations for other applications and tools belong under [zitchdog/extras/](https://github.com/theamallalgi/zitchdog/tree/main/extras).
Before adding a new integration, check whether support already exists.
Existing integrations may need updating rather than creating something new.

#### 4.2.1 Color Palette

Refer to the [extras/colors/](https://github.com/theamallalgi/zitchdog/tree/main/extras/colors) section or the [README.md](https://github.com/theamallalgi/zitchdog/blob/main/README.md) file for the individual color values.

#### 4.2.2 New Integrations

All new integrations must follow these requirements:

1. All available color variants must be implemented, currently `Grape` and `Pine`.
   Partial implementations will not be accepted as new feature contributions.
2. File naming: Theme files must follow the `zitchdog-<variant>.<ext>` naming convention, all lower case.
   ```sh
   # for example:
   touch zitchdog-grape.toml # for alacritty
   touch zitchdog-pine.conf # for kitty
   ```
3. README: Every integration must include a `README.md` containing installation
   and configuration instructions. This is mandatory.

   The README must document:
   - Installation steps.
   - Any application-specific configuration required to use the theme.

> [!IMPORTANT]
> Screenshots and other images are **not allowed** in integration READMEs.

**Pull Request title:**

```text
feat(extras): add <application> theme support
```

Example:

```text
feat(extras): add alacritty theme support
```

#### 4.2.3 Updating Existing Integrations

Existing integrations may be updated independently of the all-variants requirement above.
Contributions addressing outdated configurations, compatibility issues, broken themes, or missing variants are welcome.

Unlike new integrations, fixes do not need to implement every available variant.
However, all changes must remain consistent with the official [palettes](#421-color-palette) and existing project conventions.

**Pull Request title:**

```text
fix(extras/<application>): <description>
```

Example:

```text
fix(extras/tmux): add status bar support
```

## 5. Testing and Quality Checks

> Properly test your changes before pushing them.

Since Zitchdog is a colorscheme, testing involves visually verifying your changes
and using the test scripts provided in the [tests/](https://github.com/theamallalgi/zitchdog/tree/main/tests) folder. Instructions are provided within the files.

### 5.1 Manual Testing

Before opening a Pull Request:

- Load the theme in Neovim and check all available variants.
- Confirm that added or modified highlight groups render correctly against the relevant plugin or UI element.
- Make sure existing variants and plugin support have not been broken.
- Try using the test scripts in the `tests/` folder.
- If you added an integration under `extras/`, confirm that it applies correctly in the target application.

### 5.2 CI Pipeline

CI runs on every push to `main` and every Pull Request through GitHub Actions (`.github/workflows/ci.yml`).

It checks:

- Formatting using `stylua --check lua/`.
- Lua code using `luacheck lua/ --globals vim`.

> A Pull Request will not merge if either check fails.

### 5.3 Pre-push Git Hook

A local pre-push hook mirrors part of the CI checks before code leaves your machine.

1. First, it runs `stylua --check lua/`.
2. If formatting issues are found, automatically runs `stylua lua/`,
   prints the diff stat, and blocks the push so you can review and re-commit.
3. Runs `./scripts/verify-noop.sh` to confirm no-op behavior is preserved.
4. Only allows the push if all checks pass.

> [!WARNING]
> [Lazygit](https://github.com/jesseduffield/lazygit) users, don't forget to format your code before committing.

## 6. Project Assets and Documentation

Do not modify or replace existing project assets unless your contribution specifically concerns them.

This includes:

- Header images & Screenshots.
- Images and contents in `docs/assets`.
- Pre-set documentation and existing project information.
- README presentation and formatting.

> Do not change these as part of an unrelated fix or addition.

**If documentation needs updating because of your contribution, modify only the relevant documentation** (text only).

## 7. Pull Requests

When opening a Pull Request:

- Explain what the change does.
- Explain why the change is needed.
- Reference related issues when applicable.
- Include before/after screenshots for visual changes.
- Follow the branch and commit conventions described above.

> Pull Requests may be adjusted during review to keep the implementation simple and consistent with the project.

## 8. Final Notes

Suggestions are always welcome. Help me out!

> [!NOTE]
> Keep it simple. Explain the problem, suggest a solution if you have one, and let me figure out the rest.
> And make sure to read [Section 4: Code and Project Guidelines](#4-code-and-project-guidelines) before making any changes.

> Hoc est totum, amici!
