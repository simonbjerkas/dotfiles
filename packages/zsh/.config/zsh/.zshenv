export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

export HISTFILE="$XDG_STATE_HOME/zsh/history"

DOTFILES_PROFILE=full
if [[ -r "$XDG_STATE_HOME/dotfiles/profile" && "$(< "$XDG_STATE_HOME/dotfiles/profile")" == minimal ]]; then
  DOTFILES_PROFILE=minimal
fi

if [[ "$DOTFILES_PROFILE" == full ]]; then
  export CARGO_HOME="${CARGO_HOME:-$XDG_DATA_HOME/cargo}"
  export RUSTUP_HOME="${RUSTUP_HOME:-$XDG_DATA_HOME/rustup}"

  export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
  export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"

  if [[ -r "$XDG_DATA_HOME/bob/env/env.sh" ]]; then
    source "$XDG_DATA_HOME/bob/env/env.sh"
  fi
fi

_dotfiles_set_path() {
  typeset -gU path PATH
  local -a prefixes=("$HOME/.local/bin")
  if [[ "$DOTFILES_PROFILE" == full ]]; then
    local brew_prefix=/home/linuxbrew/.linuxbrew
    local mac_bob_bin="$HOME/Library/Application Support/bob/nvim-bin"
    if [[ "$OSTYPE" == darwin* ]]; then
      brew_prefix=/opt/homebrew
      [[ -x "$brew_prefix/bin/brew" ]] || brew_prefix=/usr/local
      [[ ! -x "$mac_bob_bin/nvim" ]] || prefixes+=("$mac_bob_bin")
    fi
    if [[ -x "$XDG_DATA_HOME/bob/nvim-bin/nvim" ]]; then
      prefixes+=("$XDG_DATA_HOME/bob/nvim-bin")
    fi
    prefixes+=("$CARGO_HOME/bin")
    if [[ -x "$brew_prefix/bin/brew" ]]; then
      prefixes+=("$brew_prefix/bin" "$brew_prefix/sbin")
    fi
  fi
  path=("${prefixes[@]}" $path)
  export PATH
}
_dotfiles_set_path

if (( $+commands[nvim] )); then
  export EDITOR="${EDITOR:-nvim}"
else
  export EDITOR="${EDITOR:-vi}"
fi
export VISUAL="${VISUAL:-$EDITOR}"
