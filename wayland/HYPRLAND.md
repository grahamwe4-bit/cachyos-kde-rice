# Install the Hyprland rice

This guide installs the Lua config tested on **Hyprland 0.57.2**, the Kitty
theme, and optionally the matching Serpantinum look. It does not install or
replace Niri or KDE.

## 1. Get the prerequisites

Install a Lua-compatible Hyprland build using the
[Hyprland installation guide](https://wiki.hypr.land/Getting-Started/Installation/).
Install [Serpantinum](https://serpantinum.dev/installation) before applying
this rice, since the shell's installer may supply a starter config of its own.
If your current desktop already works, don't reinstall its packages.

For the shortcuts and theme, have Kitty, LibreWolf or Firefox, a file manager,
`wl-clipboard`, `cliphist`, `playerctl`, JetBrains Mono and Adwaita Mono.
Install `qt6ct` if you want the Qt apps to use that theme provider.

## 2. Clone, validate, and preview

In a fresh checkout:

```sh
git clone --branch hyprland-niri --single-branch https://github.com/grahamwe4-bit/cachyos-kde-rice.git
cd cachyos-kde-rice/wayland
Hyprland --verify-config -c "$PWD/hypr/hyprland.lua"
bash install.sh hyprland --dry-run
```

Wait for `config ok`. The dry run lists destination files without touching them.
For an existing clone, switch to the `hyprland-niri` branch instead of cloning
over it.

## 3. Apply it

```sh
bash install.sh hyprland
```

For the matching bar, palette, and shell styling, start Serpantinum once so
it generates its settings, then use `bash install.sh hyprland --shell-appearance`.
Keep the **Backups:** path printed by the install you want to undo. The
appearance option merges only theme and bar settings.

If you're already running this Lua config, `hyprctl reload` reapplies the
compositor config. For the first install, when moving from a `.conf` setup,
or when the shell's startup hooks changed, log out and choose **Hyprland**
again. Save open work before logging out.

## 4. Try the shortcuts

| Shortcut | Action |
| --- | --- |
| Super + Enter | Kitty terminal |
| Super + D / E / F | Launcher / file manager / browser |
| Super + arrows | Focus another window |
| Super + Ctrl + arrows | Move a window |
| Super + Shift + arrows | Resize a window |
| Super + 1–0 / Super + Shift + 1–0 | Switch workspace / move a window to it |
| Super + W / C / H | Wallpaper / clipboard / shell settings |

If the bar is missing, check that `serpantinumd` is on your PATH and start it
with `serpantinumd start` from a terminal in Hyprland. Use
[Hyprland's config tooling](https://wiki.hypr.land/configuring/core/advanced-configuration/using-hyprctl/)
or repeat the validator above if the configuration doesn't load.
The legacy theme helper hotkeys are optional and need the existing local
`cachyos-rice` utilities.

## Roll back

Keep a terminal open. If the session won't start, use a TTY or another desktop.
Set `backup` to the exact **Backups:** path printed by the installer.
Inspect the files before copying them back:

```sh
backup='/paste/the/printed/hyprland.backup.path/here'
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
find "$backup" -type f -print
# Only run the next line after confirming this is the correct backup.
test -d "$backup" && cp -a -- "$backup/." "$cfg/"
```

The backup only contains files that already existed. If your old setup used
`hyprland.conf` and had no `hyprland.lua`, rename the **new** Lua entry file
instead of deleting it so the old config can be used. Log out and back in
to make sure the right config and startup hooks are loaded.
