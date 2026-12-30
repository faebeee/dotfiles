#!/usr/bin/env bash
# Installs the apps for an Arch based system.
# Official repo and AUR packages both go through an AUR helper (yay or paru),
# which gets bootstrapped first if neither is installed.

set -uo pipefail

PACKAGES=(
  # base tooling
  base-devel
  git
  curl
  wget
  unzip
  ripgrep
  fd
  go

  # terminal + shell
  kitty
  ghostty
  tmux
  zsh
  fzf
  lsd
  fastfetch
  btop
  neovim
  lazygit
  github-cli
  nvm

  # desktop
  rofi
  nautilus
  chromium
  zen-browser-bin

  # containers, backup, security
  podman
  podman-desktop
  pika-backup
  ufw
)

echo "####################"
echo "  AUR HELPER"
echo "####################"

if command -v yay >/dev/null 2>&1; then
  AUR_HELPER=yay
elif command -v paru >/dev/null 2>&1; then
  AUR_HELPER=paru
else
  echo "No AUR helper found. Installing yay..."
  sudo pacman -S --needed --noconfirm base-devel git
  BUILD_DIR="$(mktemp -d)"
  git clone https://aur.archlinux.org/yay-bin.git "$BUILD_DIR/yay-bin"
  (cd "$BUILD_DIR/yay-bin" && makepkg -si --noconfirm)
  rm -rf "$BUILD_DIR"
  AUR_HELPER=yay
fi

echo "####################"
echo "  INSTALLING APPS"
echo "####################"

# Try everything in one transaction first. If that fails (e.g. a single
# package was renamed), fall back to installing one by one so the rest still lands.
if ! "$AUR_HELPER" -S --needed --noconfirm "${PACKAGES[@]}"; then
  echo "Batch install failed, retrying package by package..."
  FAILED=()
  for pkg in "${PACKAGES[@]}"; do
    "$AUR_HELPER" -S --needed --noconfirm "$pkg" || FAILED+=("$pkg")
  done
  if [ ${#FAILED[@]} -gt 0 ]; then
    echo "!! Failed to install: ${FAILED[*]}"
  fi
fi

echo "####################"
echo "  OH-MY-ZSH"
echo "####################"

if [ ! -d "$HOME/.oh-my-zsh" ]; then
  # Unattended: don't start zsh, don't change shell, keep any existing .zshrc
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  echo "oh-my-zsh already installed"
fi

echo "####################"
echo "  OPENCODE"
echo "####################"

if ! command -v opencode >/dev/null 2>&1 && [ ! -x "$HOME/.opencode/bin/opencode" ]; then
  curl -fsSL https://opencode.ai/install | bash
else
  echo "opencode already installed"
fi

echo "####################"
echo "  FIREWALL"
echo "####################"

if command -v ufw >/dev/null 2>&1; then
  sudo systemctl enable --now ufw.service
  sudo ufw --force enable
fi
