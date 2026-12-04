# Noctalia

Config for the [Noctalia](https://github.com/noctalia-dev/noctalia-shell) shell (bar, launcher, control center, wallpaper manager) on Hyprland.

## Screenshot

![Noctalia](./noctalia.png)

## Highlights

- `config.toml`, `settings.toml`, and `state.toml` hold the shell's configuration and runtime state
- `palettes/` is the catalog of custom color themes available to pick from
- Pairs with [`../hyprland`](../hyprland) (`noctalia.lua` there applies the active theme to Hyprland)

## Setup

`setup.sh` symlinks `config.toml` to `~/.config/noctalia/config.toml`, seeds `settings.toml`/`state.toml` into `~/.local/state/noctalia/`, and copies the `palettes/` catalog into `~/.config/noctalia/palettes/`, then reloads `hyprctl`.

`export-config.sh` runs `noctalia config export merged` to sync the live config back into the repo.

## Themes without the sync hassle

Noctalia constantly rewrites `settings.toml`, `state.toml` and the active color palette whenever you switch a theme, tweak colors, change wallpaper, etc. Symlinking those straight into the repo meant every tweak showed up as a dirty `git status`. Instead:

- `settings.toml` and `state.toml` are **seeded once** (copied, not symlinked) into `~/.local/state/noctalia/`. The live files there are real, independent files — Noctalia can rewrite them all day and the repo stays clean. Re-running `setup.sh` never overwrites an existing live file.
- `palettes/` is the catalog of available color themes to choose from. `setup.sh` copies any preset that's missing from `~/.config/noctalia/palettes/` (new themes added to the repo show up next time you run it), but never overwrites a file that already exists locally — so tweaking the colors of your current theme only changes the local copy.
- To promote a locally-tweaked palette into the shared catalog, copy it from `~/.config/noctalia/palettes/<name>.json` back into `palettes/` and commit it.
- Noctalia also regenerates color exports for other tools outside this directory (`../hyprland/noctalia.lua`, `../../shared/btop/themes/noctalia.theme`, `../../shared/kitty/themes/noctalia.conf`). Those live inside symlinked directories, so they're tracked for a default but marked `git update-index --skip-worktree` instead.
