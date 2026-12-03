# Install the Umbriel rice

This port keeps the shared Serpantinum bar and Kitty theme, with Umbriel's own scrolling layout, workspace overview, 2 px blue/green borders, and round corners. You can switch to another desktop at the login screen.

## 1. Install the prerequisites

Use a current Umbriel release or build that accepts space-separated actions such as `spawn kitty`. Older builds use colon-separated actions and won't load this config. Follow the [Umbriel installation guide](https://docs.noctalia.dev/umbriel/installation/) and [Serpantinum's Umbriel setup](https://serpantinum.dev/configure/compositors/umbriel). Install Kitty and a browser, and make sure `serpantinum`, `serpantinumd` and `playerctl` are on your session's PATH.

## 2. Validate and install

From `wayland/` in the repo:

```sh
umbriel config validate -c umbriel/config.toml
bash install.sh umbriel --dry-run
bash install.sh umbriel
```

Validate before installing. On a validation error, check your Umbriel version and the reported line rather than applying the config. If Serpantinum has already generated its settings and you want the matching bar and palette as well, use `bash install.sh umbriel --shell-appearance`.

Save the path printed after **Backups:**. Log out after saving open work, then choose **Umbriel** from your display manager's session menu. The config starts Serpantinum once when the session starts. From an existing Umbriel session, use `umbriel msg config-reload` for config updates. If the bar doesn't appear, run `serpantinumd start` in a terminal in that session.

## 3. Try the shortcuts

| Shortcut | Action |
| --- | --- |
| Super + Enter / D / E / F | Terminal / launcher / file manager / browser |
| Super + Backspace | Umbriel's workspace overview |
| Super + Left / Right | Focus a nearby window |
| Super + Up / Down | Previous / next workspace |
| Super + Ctrl + Left / Right | Move a column |
| Super + Ctrl + Up / Down | Move the focused window to an adjacent workspace |
| Super + Shift + arrows | Fine-tune width or height |
| Super + 1–0 / Super + Shift + 1–0 | Switch to a workspace by position / move the window there |
| Super + C / W / H | Clipboard / wallpaper / shell settings |

`Mod` is Super in the native session and Alt when Umbriel is nested. Workspaces are [dynamic and per display](https://docs.noctalia.dev/umbriel/workspaces/), so shortcuts for positions beyond the currently available ones select the last workspace. Keyboard navigation is native Umbriel rather than Hyprland IPC.

## Roll back

Use a TTY or a different desktop if Umbriel won't start. Inspect and restore the backup from this install:

```sh
backup='/paste/the/printed/umbriel.backup.path/here'
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
find "$backup" -type f -print
# Restore only after verifying the backup belongs to the relevant install.
test -d "$backup" && cp -a -- "$backup/." "$cfg/"
```

Only preexisting files were backed up. If there was no old Umbriel config, move the new `umbriel/config.toml` aside instead of deleting it. Nothing in this guide requires replacing your Hyprland or Niri config.
