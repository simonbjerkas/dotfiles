# Dotfiles maintenance

Keep this personal setup easy to install, easy to audit, and usable without a full workstation stack.

## Repository map

- `install.sh` is the public installer. `install/common.sh` owns platform/profile selection, Stow, and saved profile state. `install/linux.sh` owns APT; `install/full.sh` owns shared Homebrew and developer tool setup.
- `install/minimal.apt`, `install/full.apt`, and `install/Brewfile` are the dependency lists. Keep them authoritative rather than duplicating package lists in docs.
- `packages/` contains home-relative GNU Stow packages. The `zshenv` package sets `ZDOTDIR`; `zsh` owns startup, profile gating, and interactive integrations.
- `packages/nvim/.config/nvim` holds the Neovim config and the shared Lazy lockfile `lazy-pins.json`. Keep `colors/syntax.lua` aligned with the [Syntax FM VS Code theme](https://github.com/syntaxfm/vscode-theme) and preserve both `.bicep` and `.bicepparam` highlighting.

## Installer invariants

- Native Debian stable and Ubuntu LTS require explicit `--minimal` or `--full`. WSL 2 and Apple Silicon macOS 15+ support full only.
- Minimal is APT-only, works as root without sudo, and must not clone plugins, start agents, or provision runtimes. Full uses the same Brewfile on every platform; APT supplies Linux system prerequisites only.
- Keep provisioning steps in the foreground. Stop on errors, don't adopt conflicting files or uninstall anything, and write the profile only after all steps succeed.
- `update-dotfiles` resolves its Stow symlink, pulls with `--ff-only`, and reuses the saved profile unless the user supplies a flag. Keep local configs and separate system upgrades from dotfile installation.
- Keep installer code compatible with macOS Bash 3.2. Prefer current tools and existing manifest entries over new bootstrap dependencies. Don't check in generated caches or plugin clones.

## Safe checks

- Check `install.sh`, each `install/*.sh`, and `packages/bin/.local/bin/update-dotfiles` with `bash -n`; check changed Zsh files with `zsh -n`.
- Simulate linking to an empty temporary home with `stow -n -d packages -t "$tmp_home" -R bin git misc zsh zshenv`; add `nvim tmux` for full.
- Test install routing with fake package managers or in disposable containers. Don't run the installer or update command against a real home for validation without approval.
