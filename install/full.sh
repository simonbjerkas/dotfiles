#!/usr/bin/env bash

run_official_installer() (
  local tool="$1" url="$2" interpreter="$3" script
  shift 3
  script="$(mktemp)"
  trap 'rm -f -- "$script"' EXIT
  run_step "Downloading $tool installer" curl --proto '=https' --tlsv1.2 -fsSL "$url" -o "$script"
  run_step "Installing $tool" "$interpreter" "$script" "$@"
)

install_brew_tools() {
  local prefix=/home/linuxbrew/.linuxbrew
  [[ "$PLATFORM" != macos ]] || prefix=/opt/homebrew

  if ! command -v brew >/dev/null 2>&1; then
    if [[ ! -x "$prefix/bin/brew" ]]; then
      run_official_installer Homebrew \
        https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh /bin/bash
    fi
    export PATH="$prefix/bin:$prefix/sbin:$PATH"
  fi
  command -v brew >/dev/null 2>&1 || die "Homebrew is not available on PATH."
  HOMEBREW_NO_INSTALL_CLEANUP=1 run_step "Installing full packages" \
    brew bundle install --no-upgrade --file "$DOTFILES/install/Brewfile"
}

load_bob_path() {
  local env_file="$XDG_DATA_HOME/bob/env/env.sh"
  if [[ -r "$env_file" ]]; then
    # shellcheck source=/dev/null
    source "$env_file"
  fi
  # Put Bob's defaults on PATH before `bob use` can try to edit shell files.
  export PATH="$XDG_DATA_HOME/bob/nvim-bin:$PATH"
  if [[ "$PLATFORM" == macos ]]; then
    export PATH="$HOME/Library/Application Support/bob/nvim-bin:$PATH"
  fi
}

neovim_is_current() {
  local version
  command -v nvim >/dev/null 2>&1 || return 1
  version="$(nvim --version)" || return 1
  [[ "$version" =~ ^NVIM[[:space:]]v([0-9]+)[.]([0-9]+) ]] || return 1
  ((BASH_REMATCH[1] > 0 || BASH_REMATCH[2] >= 12))
}

install_dev_tools() {
  local node_versions rust_toolchains

  if ! neovim_is_current; then
    load_bob_path
    if ! neovim_is_current; then
      run_step "Selecting Neovim nightly" bob use nightly
      neovim_is_current || die "Neovim 0.12 or newer is not available on PATH after running Bob."
    fi
  fi

  node_versions="$(fnm list)" || die "Could not list installed Node.js versions."
  if [[ "$node_versions" != *lts-latest* ]]; then
    run_step "Installing Node.js LTS" fnm install --lts
  fi
  if [[ "$node_versions" != *default* ]]; then
    run_step "Setting default Node.js version" fnm default lts-latest
  fi

  if ! command -v rustup >/dev/null 2>&1; then
    run_official_installer rustup https://sh.rustup.rs /bin/sh -y --no-modify-path
  fi
  rust_toolchains="$(rustup toolchain list)" || die "Could not list installed Rust toolchains."
  if [[ "$rust_toolchains" != stable-* && "$rust_toolchains" != *$'\nstable-'* ]]; then
    run_step "Installing stable Rust" rustup toolchain install stable --profile minimal
  fi
  if [[ "$rust_toolchains" != *'(default)'* ]]; then
    run_step "Setting default Rust toolchain" rustup default stable
  fi
  run_step "Ensuring Rust components" rustup component add --toolchain stable rustfmt rust-analyzer clippy

  run_step "Installing Ruff" uv tool install ruff
  run_step "Installing basedpyright" uv tool install basedpyright
}

install_full() {
  [[ -r "$DOTFILES/install/Brewfile" ]] || die "Brewfile not found."
  export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
  export CARGO_HOME="${CARGO_HOME:-$XDG_DATA_HOME/cargo}"
  export RUSTUP_HOME="${RUSTUP_HOME:-$XDG_DATA_HOME/rustup}"
  export PATH="$HOME/.local/bin:$CARGO_HOME/bin:$PATH"

  install_brew_tools
  install_dev_tools
}
