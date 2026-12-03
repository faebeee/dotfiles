# Arch Linux

App bootstrap for Arch Linux. Usually run through [`install-arch.sh`](../../install-arch.sh) at the repo root, which also applies all configs.

## Highlights

`install-apps.sh` bootstraps `yay` (if neither `yay` nor `paru` is installed) and installs repo + AUR packages with it: kitty, ghostty, tmux, zsh, fzf, lsd, fastfetch, btop, neovim, lazygit, github-cli, nvm, rofi, nautilus, chromium, zen-browser-bin, podman (+desktop), pika-backup, ufw, plus base tooling (base-devel, git, curl, ripgrep, fd, ...). Also installs oh-my-zsh (unattended) and [opencode](https://opencode.ai) via curl, and enables the ufw firewall.
