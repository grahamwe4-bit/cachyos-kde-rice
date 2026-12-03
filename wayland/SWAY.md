# Install the Sway rice

This uses native Sway config, Serpantinum for the bar and wallpaper, and the
shared Kitty theme. It keeps the original colors, compact gaps, and familiar
keys. Stock Sway doesn't reproduce Hyprland's blur, rounded corners, or
custom animations.

## 1. Prepare the session

Install [Sway](https://github.com/swaywm/sway/wiki) and
[Serpantinum](https://serpantinum.dev/installation) with Sway support.
Install Serpantinum first so its installer doesn't overwrite this config.
Have Kitty, LibreWolf or Firefox, a file manager, `wl-clipboard`, `cliphist`,
`playerctl`, JetBrains Mono, and Adwaita Mono. Don't start a second bar
unless you intend to run both.

## 2. Validate, preview, and install

From this repository's `wayland/` directory:

```sh
sway -C -c "$PWD/sway/config"
bash install.sh sway --dry-run
bash install.sh sway
```

Run this as your normal user from a logged-in session so `XDG_RUNTIME_DIR`
is available. Inside Sway, `swaymsg reload` loads the new binds. Log out
and select **Sway** to run the startup commands. The script doesn't switch
sessions automatically.

For the matching bar and palette, start Serpantinum once and add
`--shell-appearance` to the install. Save the printed **Backups:** path.

## 3. Try the shortcuts

| Shortcut | Action |
| --- | --- |
| Super + Enter | Kitty |
| Super + D / E / F | Launcher / file manager / browser |
| Super + arrows | Focus another window |
| Super + Ctrl + arrows | Move a window |
| Super + Shift + arrows | Resize a window |
| Super + 1–0 / Super + Shift + 1–0 | Switch workspace / move a window to it |
| Super + Backspace / Super + Shift + Backspace | Show scratchpad / send to scratchpad |
| Super + Alt + F | Toggle fullscreen |
| Super + W / C / H | Wallpaper / clipboard / shell settings |

If the bar is missing, check that `serpantinumd` is on your PATH and run
`serpantinumd start` from a terminal inside Sway.

## Roll back

Keep another desktop available as a fallback. Use the **Backups:** path
for the install you want to undo:

```sh
backup='/paste/the/printed/sway.backup.path/here'
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
find "$backup" -type f -print
# Only run this after checking that this is the correct backup.
test -d "$backup" && cp -a -- "$backup/." "$cfg/"
```

Only pre-existing files are backed up. If there was no previous user config,
rename the new `sway/config` to keep a copy and return to the system config.
Log back into Sway to restart the shell and clipboard hooks.
