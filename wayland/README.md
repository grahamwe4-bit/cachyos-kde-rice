# Hyprland and Niri rice

This is a portable snapshot of the Arch desktop: Hyprland Lua, a native Niri
KDL port, the shared Kitty theme, and Serpantinum's bar and dark palette.
The KDE installer in the parent directory is independent of this setup.

| Setup | Config | Target version |
| --- | --- | --- |
| Hyprland | `hypr/hyprland.lua` | 0.57.2 (Lua config) |
| Niri | `niri/config.kdl` | 26.04 |

Both use the same Serpantinum panels, a 2 px blue/green border, compact spacing,
rounded corners, and the Kitty theme. Browser launch prefers LibreWolf,
then Firefox. The file manager shortcut tries Ski first. Niri uses its own
column movement, workspace actions and overview: **Super+Backspace** opens
the overview. Hyprland-only animations, compositor blur, and the old
`hyprctl` theme synchronization are not ported. Serpantinum's own panel and
wallpaper features are still available on Niri.

## Tutorials

- [Hyprland: install, try the keybinds, and roll back](HYPRLAND.md)
- [Niri: install, start a session, and roll back](NIRI.md)

## Setup

1. Install [Serpantinum](https://serpantinum.dev/installation) first, plus
   the compositor you intend to use, Kitty, a browser/file manager,
   `wl-clipboard`, `cliphist`, `playerctl`, and the Adwaita Mono and
   JetBrains Mono fonts. Serpantinum and Qt theming may need `qt6ct`.
   For Niri, follow the [upstream session and portal instructions](https://github.com/niri-wm/niri/wiki/Getting-Started).
2. In this directory, preview and install **one** compositor config:

   ```sh
   bash install.sh niri --dry-run
   niri validate -c niri/config.kdl
   bash install.sh niri
   ```

   For Hyprland, substitute `hyprland` and validate with
   `Hyprland --verify-config -c "$PWD/hypr/hyprland.lua"`. The installer
   backs up replaced files and does not install packages or restart the session.
   It never overwrites the other compositor's config.
3. To also import the bar and palette, start Serpantinum once to generate
   its settings, then run the installer with `--shell-appearance`.
   It merges only appearance settings, leaving the rest of your existing
   shell settings alone. Pick a wallpaper in the shell to use its usual
   dynamic palette behavior.

The optional Hyprland-only theme hotkeys use the existing
`~/.local/bin/cachyos-rice` utility, if installed; the two optional startup
hooks likewise use `cachyos-rice-theme-tools`. Neither helper is required
for this static snapshot. Private settings, personal wallpapers, binaries,
and personal autostart entries are not shipped.
