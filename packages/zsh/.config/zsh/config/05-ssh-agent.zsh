# Share a single ssh-agent across every shell and tmux pane.
#
# Keys are intentionally not added here: `AddKeysToAgent yes` in ~/.ssh/config
# loads them on first use instead. Prompting at startup cannot work because this
# file is sourced after the p10k instant prompt, which owns the TTY.

_ssh_agent_env="${XDG_STATE_HOME:-$HOME/.local/state}/ssh/agent.env"

# Exit status 2 means "could not contact the agent"; 0 and 1 both mean it is up.
_ssh_agent_usable() {
  [[ -n "$SSH_AUTH_SOCK" && -S "$SSH_AUTH_SOCK" ]] || return 1
  ssh-add -l >/dev/null 2>&1
  (( $? != 2 ))
}

# Prefer an agent already in the environment, such as one forwarded over SSH,
# then a previously started local agent, and only then spawn a new one.
if ! _ssh_agent_usable; then
  [[ -r "$_ssh_agent_env" ]] && source "$_ssh_agent_env" >/dev/null

  if ! _ssh_agent_usable; then
    mkdir -p "${_ssh_agent_env:h}"
    (umask 077; ssh-agent -s >"$_ssh_agent_env")
    source "$_ssh_agent_env" >/dev/null
  fi
fi

unfunction _ssh_agent_usable
unset _ssh_agent_env
