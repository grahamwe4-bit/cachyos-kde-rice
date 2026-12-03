# Install the Mango rice

Use **Mango 0.18 or later**. The port keeps the blue and green borders,
compact gaps, rounded corners, Kitty and Serpantinum. Mango uses numbered
*tags* instead of workspaces. Hyprland's animation curves and `hyprctl`
hooks aren't used.

## 1. Prepare Mango

Follow the [Mango quick start](https://mangowm.github.io/docs/quick-start/)
and [Serpantinum's Mango instructions](https://serpantinum.dev/configure/compositors/mango).
Install Serpantinum first, plus Kitty, LibreWolf or Firefox, a file manager,
`playerctl`, JetBrains Mono and Adwaita Mono. Use `qt6ct` for the Qt theme
setting. Keep your existing compositor as a fallback.

## 2. Validate and install

In this repository's `wayland/` directory:

```sh
mango -c "$PWD/mango/config.conf" -p
bash install.sh mango --dry-run
bash install.sh mango
```

Run the first command with a current Mango build to check the config before
installing. Save the printed **Backups:** path. Once Serpantinum has created a
settings file, rerun the installer with `--shell-appearance` if you want the
shared bar and palette. The installer leaves your other compositor configs
alone.

Save open work and choose Mango from the login screen. If the shell is
missing, use `serpantinumd start` inside Mango. Don't autostart another bar
unless you want two bars.

## 3. Shortcuts

| Shortcut | Action |
| --- | --- |
| Super + Enter | Kitty |
| Super + D / E / F | Launcher / file manager / browser |
| Super + Backspace | Overview |
| Super + arrows | Focus horizontally or switch to an adjacent tag |
| Super + Ctrl + arrows | Swap windows horizontally or move to an adjacent tag |
| Super + 1–0 / Super + Shift + 1–0 | Switch tags / move window to a tag |
| Super + R / Super + Shift + R | Reload Serpantinum / reload Mango config |
| Super + W / C / H | Wallpaper / clipboard / settings |

## Roll back

Choose your previous compositor at login. To restore existing files, inspect
and restore the exact backup from the install you want to undo:

```sh
backup='/paste/the/printed/mango.backup.path/here'
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
find "$backup" -type f -print
test -d "$backup" && cp -a -- "$backup/." "$cfg/"
```

If Mango had no prior config, rename the new `mango/config.conf` instead of
deleting it. Log out and back in after restoring to run the usual startup
commands.
