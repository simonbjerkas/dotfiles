ZSH_CONFIG_DIR="$ZDOTDIR/config"

if [[ "$DOTFILES_PROFILE" == minimal ]]; then
  source "$ZSH_CONFIG_DIR/00-bootstrap.zsh"
  source "$ZSH_CONFIG_DIR/40-aliases.zsh"
  autoload -Uz compinit
  compinit
  return
fi

# Auto-start tmux — must run before p10k hijacks the terminal
if [[ -t 0 && -t 1 && -z "$TMUX" && -z "$NO_TMUX" ]] && command -v tmux &>/dev/null; then
  tmux attach 2>/dev/null || SHELL="${commands[zsh]:-$SHELL}" tmux new -s main
fi

# Avoid stale/incorrect TERM_PROGRAM inside tmux/WSL
if [ -n "$TMUX" ]; then
  unset TERM_PROGRAM
fi

# Powerlevel10k instant prompt (must stay near top)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Zinit setup
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [[ ! -r "$ZINIT_HOME/zinit.zsh" ]]; then
  if ! mkdir -p "${ZINIT_HOME:h}" ||
    ! git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"; then
    print -u2 "Could not install Zinit; continuing without Zinit plugins."
  fi
fi

if [[ -r "$ZINIT_HOME/zinit.zsh" ]]; then
  source "$ZINIT_HOME/zinit.zsh"
fi

for file in "$ZSH_CONFIG_DIR"/*.zsh(.N); do
  source "$file"
done

if (( $+functions[p10k] )) && [[ -r "$ZDOTDIR/.p10k.zsh" ]]; then
  source "$ZDOTDIR/.p10k.zsh"
fi

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

if [[ -r "$HOME/.local/bin/env" ]]; then
  source "$HOME/.local/bin/env"
fi
