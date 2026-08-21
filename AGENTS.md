# Repository Guidelines

## Project Overview

Romeokube is an opinionated Bash-based workstation setup harness for **Ubuntu 24.04+**. It provisions a fresh install with terminal tools, desktop apps, GNOME tweaks, themes, fonts, shell configs, and developer environments through interactive `gum` menus. The project is entirely shell scripts; there is no compiled code or build step.

## Architecture & Data Flow

```
boot.sh / bin/romeokube
        │
        ▼
    install.sh (first-run orchestrator)
        │
        ├──► install/terminal.sh  →  runs every install/terminal/*.sh in order
        │
        └──► install/desktop.sh   →  runs every install/desktop/*.sh in order
                                      (GNOME-only)

bin/romeokube ──► header.sh + menu.sh
                     │
                     ├── theme.sh      →  themes/<name>/ + themes/set-*-theme.sh
                     ├── font.sh       →  installs Nerd Fonts, updates configs
                     ├── font-size.sh  →  configs/alacritty/font-size.toml
                     ├── install.sh    →  per-app, language, database installers
                     ├── update.sh     →  manually-managed app updates
                     ├── uninstall.sh  →  uninstall/ picker
                     ├── migrate.sh    →  migrations/ scripts newer than last commit
                     └── manual.sh     →  opens browser to docs
```

**Versioning**: single `version` file at repo root; dependency pins in `versions`.

**Migrations**: timestamped shell scripts under `migrations/`, executed by `bin/romeokube-sub/migrate.sh` after `git pull` if newer than the last commit.

## Key Directories

- `bin/` — CLI entry point and post-install TUI.
- `bin/romeokube-sub/` — sourced subcommand scripts (`menu.sh`, `theme.sh`, `install.sh`, `update.sh`, `uninstall.sh`, `migrate.sh`, `font.sh`, `font-size.sh`, `manual.sh`, `header.sh`).
- `install/` — installer pipeline: `install.sh` → `terminal.sh` / `desktop.sh`. Apps split into `install/terminal/` and `install/desktop/`, each with `required/` and `optional/` subdirs.
- `uninstall/` — one script per removable app, mirroring installer names with `app-` prefix.
- `themes/` — per-theme bundles containing configs for Alacritty, Zellij, Neovim, btop, plus per-tool setup scripts for GNOME, VS Code, and Top Hat.
- `configs/` — default config files (starship, zshrc, bashrc, alacritty, neovim, zellij, btop, ulauncher, fastfetch, xcompose).
- `defaults/` — fallback shell configs under `bash/` and `zsh/`, plus `xcompose`.
- `applications/` — sample desktop `.desktop` launcher scripts.
- `migrations/` — timestamped shell scripts for schema/config changes.

## Development Commands

There is **no build, test, or lint step**. This is a pure Bash project.

```bash
# Run the post-install menu locally
bin/romeokube

# Run fresh-install bootstrap (installs git, clones repo, runs installer)
bash boot.sh

# Run a single installer directly
bash install/terminal/required/app-gum.sh
bash install/desktop/app-chrome.sh

# Update Romeokube and run pending migrations
bin/romeokube-sub/update.sh
# or
bash bin/romeokube-sub/migrate.sh
```

## Code Conventions & Common Patterns

- **Language**: Bash, `#!/bin/bash`-style scripts sourced by the orchestrator.
- **Dependency on `gum`**: All interactive prompts use `gum choose`, `gum input`, `gum file`. The project installs `gum` first in `install/terminal/required/app-gum.sh` and expects it in PATH for menus.
- **Idempotent app installers**: Each app has one script under `install/desktop/` or `install/terminal/` named `app-<name>.sh`. They must be re-runnable and are typically invoked in sorted glob order.
- **Version pinning**: Tool versions are declared in the `versions` file and sourced at the top of `install.sh`.
- **Theme system**: A theme bundle under `themes/<name>/` is copied/applied by `themes/set-*-theme.sh` scripts. `bin/romeokube-sub/theme.sh` selects a theme and applies it across Alacritty, Zellij, Neovim, btop, GNOME, VS Code, and Top Hat.
- **Config install**: Themes and installer scripts copy configs from `configs/` into the user’s `~/.config/` tree. Some tools use `configs/<tool>/` directly; others use `defaults/<shell>/`.
- **OS/arch guard**: `install/check-version.sh` aborts if not Ubuntu 24.04+ or not x86_64/i686.
- **Rollback logging**: `install.sh` sets a rollback log trap before running installer pipelines.

## Important Files

- `README.md` — project pitch and links.
- `EXTENSIONS.md` — community extras and extensions.
- `TOOLS_CUSTOMIZATION.txt` — **primary guide** to defaults, optional tools, customization points, and exact file paths.
- `bin/romeokube` — post-install CLI entry point.
- `boot.sh` — bootstrap script that clones the repo and runs `install.sh`.
- `install.sh` — main installer orchestrator.
- `bin/romeokube-sub/menu.sh` — top-level TUI menu dispatcher.
- `version` / `versions` — release and dependency pins.

## Runtime/Tooling Preferences

- **OS**: Ubuntu 24.04+ only; x86_64/i686.
- **Shell**: Bash. Interactive UI relies on `gum`.
- **Package managers**: `apt` for system packages, `git` for clone, `brew` for some userland tools (e.g., Neovim, Zellij, LazyGit).
- **No Node/Bun/Python runtime**: this is not a Node project.

## Testing & QA

There are **no tests, CI pipelines, or linting rules** in this repository. Verification is manual: run the installer or menu in a disposable Ubuntu environment and inspect the resulting configs/installed packages.

---

*Generated from repo-wide exploration on 2026-08-19.*
