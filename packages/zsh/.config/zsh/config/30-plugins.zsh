# Powerlevel10k
if [[ "$OS" != macos && -r "$XDG_DATA_HOME/powerlevel10k/powerlevel10k.zsh-theme" ]]; then
  source "$XDG_DATA_HOME/powerlevel10k/powerlevel10k.zsh-theme"
elif (( $+functions[zinit] )); then
  zinit ice depth=1
  zinit light romkatv/powerlevel10k
fi

if (( $+functions[zinit] )); then
  zinit snippet OMZP::command-not-found
  zinit snippet OMZP::git
  zinit light MichaelAquilina/zsh-you-should-use
  zinit light Aloxaf/fzf-tab
  zinit light zsh-users/zsh-completions
  zinit light zsh-users/zsh-autosuggestions
  zinit light zsh-users/zsh-syntax-highlighting
fi

# Load completions
autoload -Uz compinit
compinit

if (( $+functions[zinit] )); then
  zinit cdreplay -q
fi
