DIR="$(pwd -P)"

rm -f "$HOME/.config/hypr"
ln -sf "$DIR/hypr" "$HOME/.config/hypr"

mkdir -p "$HOME/.config/noctalia" "$HOME/.local/state/noctalia"

rm -f "$HOME/.config/noctalia/config.toml"
ln -sf "$DIR/noctalia/config.toml" "$HOME/.config/noctalia/config.toml"

# settings.toml / state.toml hold the *current* theme (active palette, mode,
# wallpaper paths, ...) plus other runtime state that Noctalia keeps
# rewriting as you use it. They are seeded once from the repo's defaults
# instead of symlinked, so tweaking colors/wallpapers never dirties the repo.
# An existing symlink (from an older version of this script) is replaced by
# a real, independent copy; an existing real file is left untouched.
seed_file() {
  local src="$1" dst="$2"
  if [ ! -e "$dst" ] || [ -L "$dst" ]; then
    rm -f "$dst"
    cp "$src" "$dst"
  fi
}
seed_file "$DIR/noctalia/settings.toml" "$HOME/.local/state/noctalia/settings.toml"
seed_file "$DIR/noctalia/state.toml" "$HOME/.local/state/noctalia/state.toml"

# noctalia/palettes/ is the catalog of available themes to pick from. Presets
# are copied in without ever overwriting an existing file, so new palettes
# added to the repo show up on the next run, while local tweaks to the
# active palette's colors stay local and don't need to be committed. To
# share a tweaked palette, copy it back into noctalia/palettes/ and commit.
if [ -L "$HOME/.config/noctalia/palettes" ]; then
  rm -f "$HOME/.config/noctalia/palettes"
fi
mkdir -p "$HOME/.config/noctalia/palettes"
for f in "$DIR"/noctalia/palettes/*.json; do
  [ -e "$f" ] || continue
  cp -n "$f" "$HOME/.config/noctalia/palettes/$(basename "$f")"
done

hyprctl reload
