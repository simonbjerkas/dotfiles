# safer and better defaults
alias rm="rm -i"
alias cp="cp -i"
alias mv="mv -i"
alias mkdir="mkdir -p"
alias df="df -h"

# modern replacements
if (( $+commands[eza] )); then
  alias ls='eza'
  alias ll='eza -lah --group-directories-first --git'
  alias la='eza -a --group-directories-first'
  alias lt='eza --tree --level=2 --group-directories-first'
fi

if (( $+commands[fd] )); then
  alias fd='fd --color=always'
elif (( $+commands[fdfind] )); then
  alias fd='fdfind --color=always'
fi

if (( $+commands[batcat] )); then
  alias cat='batcat'
elif (( $+commands[bat] )); then
  alias cat='bat'
fi

# navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# zoxide
alias za='zoxide add'
alias zq='zoxide query'
alias zr='zoxide remove'

# tmux
alias ta='tmux attach -t'
alias tn='tmux new -s'
alias tnd='tmux new -d -s'
alias tl='tmux ls'
alias tk='tmux kill-session -t'
alias ts='tmux switch-client -t'

# ide
if (( $+commands[nvim] )); then
  alias vi='nvim'
  alias vim='nvim'
fi

# save me from mistyping
alias sl="ls"

# update system packages
if [[ "$OSTYPE" == darwin* ]] && (( $+commands[brew] )); then
  alias update='brew update && brew upgrade'
elif [[ "$OSTYPE" == linux* ]] && (( $+commands[apt] )); then
  alias update='sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove -y'
fi

# reload shell
alias reload="exec zsh"

# copilot
alias co="copilot"

# Wayland clipboard aliases
if [[ "$OSTYPE" != darwin* ]] && (( $+commands[wl-copy] && $+commands[wl-paste] )); then
  alias pbcopy='wl-copy'
  alias pbpaste='wl-paste'
fi
