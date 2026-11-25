# WSL-only: expose Windows-side tools that aren't on PATH.
[[ -r /proc/sys/fs/binfmt_misc/WSLInterop ]] || return 0

# VS Code `code` CLI (opens folders via the WSL extension).
# Appended so VS Code's own remote CLI in its integrated terminal still wins.
if ! command -v code >/dev/null 2>&1 && command -v wslpath >/dev/null 2>&1; then
  _win_c="$(wslpath -u 'C:\' 2>/dev/null)"
  _vscode_bins=(
    "${_win_c%/}"/Program\ Files/Microsoft\ VS\ Code/bin(N/)
    "${_win_c%/}"/Users/*/AppData/Local/Programs/Microsoft\ VS\ Code/bin(N/)
  )
  (( ${#_vscode_bins} )) && path+=("${_vscode_bins[1]}")
  unset _win_c _vscode_bins
fi
