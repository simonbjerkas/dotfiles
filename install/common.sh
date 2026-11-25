#!/usr/bin/env bash

PROFILE_FILE="$HOME/.local/state/dotfiles/profile"

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

usage() {
  printf 'Usage: %s [--minimal | --full]\n' "${0##*/}"
  printf '  --minimal  Native Linux only: lean Zsh and basic CLI tools\n'
  printf '  --full     Complete setup; default on WSL 2 and macOS\n'
}

usage_error() {
  printf 'Error: %s\n' "$*" >&2
  usage >&2
  exit 2
}

parse_install_args() {
  REQUESTED_PROFILE=
  case "$#:${1:-}" in
    0:) ;;
    1:--minimal) REQUESTED_PROFILE=minimal ;;
    1:--full) REQUESTED_PROFILE=full ;;
    1:--help | 1:-h)
      usage
      exit 0
      ;;
    *) usage_error "Choose exactly one install profile." ;;
  esac
}

detect_platform() {
  local kernel release version ID=
  kernel="$(uname -s)"
  case "$kernel" in
    Darwin)
      PLATFORM=macos
      version="$(sw_vers -productVersion)"
      [[ "$(uname -m)" == arm64 && "${version%%.*}" =~ ^[0-9]+$ && "${version%%.*}" -ge 15 ]] ||
        die "macOS requires Apple Silicon and macOS 15 or newer."
      ;;
    Linux)
      PLATFORM=linux
      release="$(uname -r)"
      # Containers can inherit a WSL kernel without being a WSL distro.
      if [[ ! -e /.dockerenv && ! -e /run/.containerenv ]] &&
        [[ "$release" == *[Mm]icrosoft* || "$release" == *WSL2* || -n "${WSL_DISTRO_NAME:-}${WSL_INTEROP:-}" ]]; then
        PLATFORM=wsl
        [[ "$release" != *-Microsoft ]] || die "WSL 1 is not supported. Use WSL 2."
      fi
      # shellcheck source=/dev/null
      source /etc/os-release
      case "$ID" in
        debian | ubuntu) ;;
        *) die "Linux and WSL require Debian or Ubuntu (found ${ID:-unknown})." ;;
      esac
      ;;
    *) die "Unsupported operating system: $kernel" ;;
  esac
}

select_profile() {
  if [[ "$PLATFORM" == linux ]]; then
    [[ -n "$REQUESTED_PROFILE" ]] || usage_error "Native Linux requires --minimal or --full."
    PROFILE="$REQUESTED_PROFILE"
  else
    [[ "$REQUESTED_PROFILE" != minimal ]] || usage_error "$PLATFORM only supports the full profile."
    PROFILE=full
  fi

  if [[ "$PROFILE" == full ]]; then
    ((EUID != 0)) || die "Run the full install as your regular user, not as root."
    if [[ "$PLATFORM" != macos ]]; then
      case "$(uname -m)" in
        x86_64 | aarch64) ;;
        *) die "Full Linux installs require x86-64 or ARM64." ;;
      esac
    fi
  fi
}

read_profile() {
  [[ -e "$PROFILE_FILE" ]] || return 0
  IFS= read -r REQUESTED_PROFILE <"$PROFILE_FILE" ||
    die "Cannot read $PROFILE_FILE. Choose --minimal or --full explicitly."
  case "$REQUESTED_PROFILE" in
    minimal | full) ;;
    *) die "Invalid profile in $PROFILE_FILE. Choose --minimal or --full explicitly." ;;
  esac
}

run_step() {
  printf '\n==> %s\n' "$1"
  shift
  local status=0
  "$@" || status=$?
  if ((status != 0)); then
    printf 'Failed (%d):' "$status" >&2
    printf ' %q' "$@" >&2
    printf '\n' >&2
    exit "$status"
  fi
}

link_dotfiles() {
  local packages=(bin git misc zsh zshenv)
  [[ "$PROFILE" != full ]] || packages+=(nvim tmux)
  run_step "Preparing home directories" mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.local/state/zsh"
  run_step "Linking dotfiles with GNU Stow" \
    stow --dir="$DOTFILES/packages" --target="$HOME" --restow "${packages[@]}"
}

save_profile() (
  local temporary
  [[ ! -d "$PROFILE_FILE" ]] || die "$PROFILE_FILE is a directory."
  mkdir -p "$(dirname "$PROFILE_FILE")"
  temporary="$(mktemp "$PROFILE_FILE.XXXXXX")"
  trap 'rm -f -- "$temporary"' EXIT
  printf '%s\n' "$PROFILE" >"$temporary"
  mv -f -- "$temporary" "$PROFILE_FILE"
)
