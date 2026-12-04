# Hyprland + Noctalia

Config for [Hyprland](https://hypr.land) window manager and the [Noctalia](https://github.com/noctalia-dev/noctalia-shell) shell, on Linux.

## Screenshots

![Hyprland](./hypr/hypr.png)

![Noctalia](./noctalia/noctalia.png)

## Highlights

- `hypr/` is a Lua-based Hyprland config: entry point `hyprland.lua` + modules under `config/` for animations, autostart, colors, decorations, environment, inputs, misc, monitors, variables, windowrules, workspaces
- `config/binds.lua`: `SUPER`-key bindings for window focus/move/resize, workspace switching (1-9), launcher/terminal/browser/calculator, volume/brightness/media keys, screenshots, and Noctalia panel toggles (launcher, control center, session, wallpaper, clipboard)
- `noctalia.lua` wires up the Noctalia shell integration; `xdph.conf` configures `xdg-desktop-portal-hyprland`
- `noctalia/config.toml`, `noctalia/settings.toml`, and `noctalia/state.toml` hold the shell's own configuration and state

## Setup

`setup.sh` symlinks `hypr/` to `~/.config/hypr` and `noctalia/config.toml` to `~/.config/noctalia/config.toml`, then reloads `hyprctl`.

`export-config.sh` runs `noctalia config export merged` to sync the live config back into the repo.

## Themes without the sync hassle

Noctalia constantly rewrites `settings.toml`, `state.toml` and the active color palette whenever you switch a theme, tweak colors, change wallpaper, etc. Symlinking those straight into the repo meant every tweak showed up as a dirty `git status`. Instead:

- `noctalia/settings.toml` and `noctalia/state.toml` are **seeded once** (copied, not symlinked) into `~/.local/state/noctalia/`. The live files there are real, independent files — Noctalia can rewrite them all day and the repo stays clean. Re-running `setup.sh` never overwrites an existing live file.
- `noctalia/palettes/` is the catalog of available color themes to choose from. `setup.sh` copies any preset that's missing from `~/.config/noctalia/palettes/` (new themes added to the repo show up next time you run it), but never overwrites a file that already exists locally — so tweaking the colors of your current theme only changes the local copy.
- To promote a locally-tweaked palette into the shared catalog, copy it from `~/.config/noctalia/palettes/<name>.json` back into `noctalia/palettes/` and commit it.
- `hypr/hyprmon.lua` holds the monitor layout HyprMon detects for the current machine, so it's **not tracked in git at all** (`.gitignore`'d). Since `hyprland.lua` unconditionally `require`s it, `setup.sh` seeds a harmless single-monitor default the first time the file is missing, and never touches it again — re-run HyprMon on each machine to detect its real monitors.
- `hypr/noctalia.lua` (Noctalia's generated Hyprland color export) lives inside the symlinked `hypr/` directory, so it can't be seeded separately like the files above. It's still tracked for a sane default on fresh installs, but is marked `git update-index --skip-worktree` so Noctalia rewriting it locally doesn't show up as a diff. The same trick is used for `shared/btop/themes/noctalia.theme` and `shared/kitty/themes/noctalia.conf`, which Noctalia also regenerates on every theme change.
- If you ever want to pull in upstream changes to one of these `skip-worktree` files, run `git update-index --no-skip-worktree <path>` first, then `git checkout -- <path>` (or pull/merge), and re-apply `--skip-worktree` afterwards.
