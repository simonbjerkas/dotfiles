# dotfiles

Personal dotfiles managed with GNU Stow: a lean shell for Linux containers or a full workstation setup.

## Installation

Clone the repo, then choose the command for your platform:

```bash
git clone https://github.com/simonbjerkas/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

| Platform | Command |
| --- | --- |
| Native Debian stable / Ubuntu LTS | `./install.sh --minimal` or `./install.sh --full` (required) |
| WSL 2 with Debian stable / Ubuntu LTS | `./install.sh` or `./install.sh --full` |
| Apple Silicon macOS 15+ | `./install.sh` or `./install.sh --full` |

**Minimal** uses APT for Zsh, Git, and small CLI helpers. It links the shell, Git, and utility configurations without downloading shell plugins, starting an SSH agent, or installing Neovim, tmux, or language runtimes. It works as root without sudo. In a bare container, install `git` and `ca-certificates` with APT before cloning. If `eza` is unavailable, plain `ls` works.

**Full** uses one [Brewfile](install/Brewfile) on macOS, Linux, and WSL 2. Linux and WSL also install APT prerequisites on x86-64 or ARM64. Full links Neovim and tmux and sets up Node.js LTS, stable Rust, and Python tools. Run as your regular user with sudo available for Linux system packages and Homebrew bootstrap. WSL installs only inside the Linux distro.

The installer links into `$HOME` without taking over conflicting files. Start the configured shell with `exec zsh -l`; the installer doesn't change your login shell. Full shell startup downloads Zinit plugins on first use.

If you work with repositories that use Git LFS, install `git-lfs` separately. It isn't needed for ordinary Git use.

## Repository layout

- `install.sh` selects the platform and profile. `install/` contains the package manifests and provisioning logic.
- `packages/` contains Stow packages. Their paths mirror your home directory. `zshenv` points Zsh at `packages/zsh/.config/zsh` through the installed links.
- [AGENTS.md](AGENTS.md) records maintenance conventions and safe validation commands.

## Updating

Once `~/.local/bin` is on `PATH`, run from any directory:

```bash
update-dotfiles
```

This fast-forwards the checkout, then reuses the last successful profile. On native Linux with no saved profile, pass `update-dotfiles --minimal` or `update-dotfiles --full`. To apply local changes without pulling, run the appropriate install command from the repo.

The installer records the selected profile in `~/.local/state/dotfiles/profile`. Switching to minimal on native Linux doesn't uninstall tools or remove links from a previous full setup; it changes what the installer manages and what starts with Zsh.

## Neovim

The config needs Neovim 0.12 or newer; full installs use Bob's nightly if a compatible version isn't already available. Tree-sitter also needs `curl`, `tar`, a C compiler, and the Tree-sitter CLI 0.26.1 or newer.

Run `:checkhealth dotfiles` to check the setup and `:Lazy restore` to restore the plugin versions in `lazy-pins.json`. The old local `lazy-lock.json` is left untouched.

