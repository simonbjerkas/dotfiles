#!/usr/bin/env bash

install_linux_packages() {
  local apt=(apt-get)
  local packages=()
  local manifest="$DOTFILES/install/$PROFILE.apt"
  local package candidate

  command -v apt-get >/dev/null 2>&1 || die "APT is required on Linux and WSL."
  if ((EUID != 0)); then
    command -v sudo >/dev/null 2>&1 || die "Run as root or install sudo to use APT."
    apt=(sudo apt-get)
  fi

  [[ -r "$manifest" ]] || die "Cannot read package list: $manifest"
  while IFS= read -r package || [[ -n "$package" ]]; do
    [[ -n "$package" && "$package" != \#* ]] || continue
    packages+=("$package")
  done <"$manifest"
  [[ "${#packages[@]}" -ne 0 ]] || die "No packages listed in $manifest"

  run_step "Updating APT package index" "${apt[@]}" update
  if [[ "$PROFILE" == minimal ]]; then
    candidate="$(LC_ALL=C apt-cache policy eza | awk '$1 == "Candidate:" { print $2 }')" ||
      die "Could not check APT availability for eza."
    if [[ -n "$candidate" && "$candidate" != '(none)' ]]; then
      packages+=(eza)
    else
      printf 'eza is not available from APT; using ls instead.\n'
    fi
  fi
  run_step "Installing APT packages" "${apt[@]}" install -y --no-install-recommends "${packages[@]}"
}
