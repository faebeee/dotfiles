# kitty

Config for [kitty](https://sw.kovidgoyal.net/kitty/), a GPU-accelerated terminal emulator.

## Highlights

- `background_opacity 0.6` for a translucent window
- `cursor_trail 1` for a subtle cursor trail effect
- `window_padding_width 4` for comfortable padding
- `cyberpunk` theme (dark, neon pink/purple/cyan palette), included via `include ./theme.conf` -> `themes/cyberpunk.conf`

## Setup

`setup.sh` symlinks `kitty.conf` to `~/.config/kitty/kitty.conf` and `themes` to `~/.config/kitty/themes`.

## Usage

- Run `shared/kitty/setup.sh` from this repository to install the config and theme link
- Add more themes by dropping additional `*.conf` files into `themes/` and updating the `include` line in `kitty.conf`
