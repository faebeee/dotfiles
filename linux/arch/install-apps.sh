sudo pacman -S kitty \
  rofi \
  nautilus \
  lazygit \
  tmux \
  zsh \
  nvim \
  chromium-browser zen-browser-bin \
  podman \
  podman-desktop \
  pika-backup \
  nvm \
  fzf \
  ufw \
  github-cli

# ZSH
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Enable firewall
sudo ufw enable
