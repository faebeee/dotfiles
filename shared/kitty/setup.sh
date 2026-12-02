rm -rf "$HOME/.config/kitty/kitty.conf"
ln -sf "$(pwd -P)/kitty.conf" "$HOME/.config/kitty/kitty.conf"
rm -rf "$HOME/.config/kitty/themes"
ln -sf "$(pwd -P)/themes" "$HOME/.config/kitty/themes"
