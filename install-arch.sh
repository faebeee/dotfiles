#!/usr/bin/env bash
# Sets up a fresh Arch based machine with these dotfiles:
#   1. updates the system
#   2. installs apps (linux/arch/install-apps.sh)
#   3. makes zsh the default shell
#   4. runs every config setup script for Linux + shared configs
#
# Usage: ./install-arch.sh [--skip-apps] [--skip-configs] [--with-greeter]

set -uo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

SKIP_APPS=false
SKIP_CONFIGS=false
WITH_GREETER=false

for arg in "$@"; do
  case "$arg" in
  --skip-apps) SKIP_APPS=true ;;
  --skip-configs) SKIP_CONFIGS=true ;;
  --with-greeter) WITH_GREETER=true ;;
  -h | --help)
    sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'
    echo
    echo "  --skip-apps      don't update the system or install packages"
    echo "  --skip-configs   don't run the config setup scripts"
    echo "  --with-greeter   also set up noctalia-greeter (restarts greetd!)"
    exit 0
    ;;
  *)
    echo "Unknown option: $arg (see --help)"
    exit 1
    ;;
  esac
done

FAILED_STEPS=()

header() {
  echo
  echo "########################################"
  echo "  $1"
  echo "########################################"
}

# Runs a setup script from inside its own directory, because the scripts
# resolve their files via $(pwd -P).
run_setup() {
  local dir="$1"
  local script="${2:-setup.sh}"
  local path="$DOTFILES/$dir/$script"

  header "$dir/$script"
  if [ ! -f "$path" ]; then
    echo "!! $path not found, skipping"
    FAILED_STEPS+=("$dir/$script (missing)")
    return
  fi
  if ! (cd "$DOTFILES/$dir" && bash "./$script"); then
    echo "!! $dir/$script exited with an error"
    FAILED_STEPS+=("$dir/$script")
  fi
}

# --- Preflight ---------------------------------------------------------------

if ! command -v pacman >/dev/null 2>&1; then
  echo "pacman not found. This script only works on Arch based systems."
  exit 1
fi

if [ "$EUID" -eq 0 ]; then
  echo "Don't run this as root. Run it as your user, sudo is used where needed."
  exit 1
fi

# Ask for the sudo password once and keep the ticket alive until we're done
sudo -v || exit 1
while true; do
  sudo -n true
  sleep 60
  kill -0 "$$" 2>/dev/null || exit
done 2>/dev/null &
SUDO_KEEPALIVE_PID=$!
trap 'kill "$SUDO_KEEPALIVE_PID" 2>/dev/null' EXIT

# --- Packages ----------------------------------------------------------------

if [ "$SKIP_APPS" = false ]; then
  header "System update"
  sudo pacman -Syu --noconfirm || FAILED_STEPS+=("system update")

  run_setup linux/arch install-apps.sh
fi

# --- Default shell -----------------------------------------------------------

header "Default shell"
ZSH_PATH="$(command -v zsh || true)"
if [ -z "$ZSH_PATH" ]; then
  echo "!! zsh not installed, skipping"
  FAILED_STEPS+=("default shell")
elif [ "$(getent passwd "$USER" | cut -d: -f7)" != "$ZSH_PATH" ]; then
  sudo chsh -s "$ZSH_PATH" "$USER" || FAILED_STEPS+=("default shell")
else
  echo "zsh is already the default shell"
fi

# --- Configs -----------------------------------------------------------------

if [ "$SKIP_CONFIGS" = false ]; then
  # Parent dirs some setup scripts expect to exist
  mkdir -p \
    "$HOME/.config/ghostty" \
    "$HOME/.config/noctalia" \
    "$HOME/.local/state/noctalia" \
    "$HOME/.local/share/applications" \
    "$HOME/Pictures"

  # Shared
  run_setup shared/git
  run_setup shared/zsh
  run_setup shared/tmux
  run_setup shared/nvim
  run_setup shared/kitty
  run_setup shared/btop
  run_setup shared/wallpapers

  # Linux
  run_setup linux/rofi
  run_setup linux/chromium-apps
  run_setup linux/hyprland
  run_setup linux/noctalia

  if [ "$WITH_GREETER" = true ]; then
    run_setup linux/noctalia-greeter
  fi
fi

# --- Summary -----------------------------------------------------------------

header "Done"
if [ ${#FAILED_STEPS[@]} -gt 0 ]; then
  echo "Finished with problems in:"
  for step in "${FAILED_STEPS[@]}"; do
    echo "  - $step"
  done
  exit 1
fi

echo "Everything is set up. Log out and back in (or reboot) to start using zsh."
