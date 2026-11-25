#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=install/common.sh
source "$DOTFILES/install/common.sh"

parse_install_args "$@"
detect_platform
select_profile
printf 'Installing dotfiles: %s (%s)\n' "$PROFILE" "$PLATFORM"

if [[ "$PLATFORM" != macos ]]; then
  # shellcheck source=install/linux.sh
  source "$DOTFILES/install/linux.sh"
  install_linux_packages
fi

if [[ "$PROFILE" == full ]]; then
  # shellcheck source=install/full.sh
  source "$DOTFILES/install/full.sh"
  install_full
fi

link_dotfiles
save_profile
printf '\nDotfiles installation complete (%s). Refresh with: exec zsh -l\n' "$PROFILE"
