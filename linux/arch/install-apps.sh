sudo pacman -S kitty
sudo pacman -S rofi
sudo pacman -S nautilus
sudo pacman -S lazygit
sudo pacman -S tmux
sudo pacman -S zsh
sudo pacman -S nvim
sudo pacman -S chromium-browser
sudo pacman -S zen-browser-bin
sudo pacman -S podman
sudo pacman -S podman-desktop
sudo pacman -S pika-backup
sudo pacman -S nvm
sudo pacman -S fzf
sudo pacman -S ufw
sudo pacman -S github-cli

# ZSH
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Enable firewall
sudo ufw enable
