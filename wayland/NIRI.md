# Install the Niri rice

This is a native **Niri 26.04** config, not a Hyprland config running on Niri.
You can keep Hyprland installed and select either session at login. Kitty and
optional Serpantinum appearance settings are shared across the two sessions.

## 1. Get the prerequisites

Follow [Niri's installation and session guide](https://github.com/niri-wm/niri/wiki/Getting-Started)
to install Niri and the portal setup for your distro. Install
[Serpantinum](https://serpantinum.dev/installation) with Niri support before
applying this rice. Have Kitty, LibreWolf or Firefox, a file manager,
`wl-clipboard`, `cliphist`, `playerctl`, JetBrains Mono and Adwaita Mono.
Install `qt6ct` if you want the Qt apps to use that theme provider.

## 2. Clone, validate, and preview

In a fresh checkout:

```sh
git clone --branch hyprland-niri --single-branch https://github.com/grahamwe4-bit/cachyos-kde-rice.git
cd cachyos-kde-rice/wayland
niri validate -c niri/config.kdl
bash install.sh niri --dry-run
```

The validator should report that the config is valid. The dry run doesn't
write files. If you already have the repo, switch the existing checkout to
`hyprland-niri` instead of cloning again.

## 3. Apply it and start Niri

```sh
bash install.sh niri
```

Save the **Backups:** path printed by the installer. Log out and choose
**Niri** at the login screen. From a TTY instead, follow the upstream guide
for `niri-session`, which starts the session services needed by portals.
This installer doesn't change which desktop is selected at login.

Once Serpantinum has generated its settings, run
`bash install.sh niri --shell-appearance` from the repo to also import the
bar layout and dark palette. Restart the shell when convenient. Choose a
wallpaper from the shell's wallpaper picker. The port does not include
Hyprland's compositor blur, animation curves, or `hyprctl` theme hooks.

## 4. Get around

| Shortcut | Action |
| --- | --- |
| Super + Enter | Kitty terminal |
| Super + D / E / F | Launcher / file manager / browser |
| Super + Backspace | Niri overview |
| Super + Left / Right | Focus a column |
| Super + Up / Down | Focus a window or workspace |
| Super + Ctrl + Left / Right | Move a column |
| Super + Shift + arrows | Resize column width or window height |
| Super + 1–0 / Super + Shift + 1–0 | Switch workspace / move a window to it |
| Super + W / C / H | Wallpaper / clipboard / shell settings |

If the shell doesn't start, run `serpantinumd start` from a terminal in the
Niri session. If you're seeing two bars, check whether Waybar is still
launching from your previous setup. If screen sharing or file dialogs are
missing, check the portal section of the upstream guide.

## Roll back

Keep Hyprland available as a fallback at the login screen. If you just want
the previous Niri/Kitty/shell settings back, use the **Backups:** path for
the relevant install:

```sh
backup='/paste/the/printed/niri.backup.path/here'
cfg="${XDG_CONFIG_HOME:-$HOME/.config}"
find "$backup" -type f -print
# Only run the next line after confirming this is the correct backup.
test -d "$backup" && cp -a -- "$backup/." "$cfg/"
```

The backup only contains files that already existed. If this was a clean
install with no previous Niri config, rename the new `niri/config.kdl`
rather than deleting it, then start a fresh Niri session to generate the
default config. This won't touch the Hyprland config.
