# Desktop rice: Linux and Windows

Pick the tutorial for your desktop. The Linux ports use the same Serpantinum
bar, forest palette, and Kitty theme. The Windows port recreates the tiling
and colors with native Windows tools instead of trying to run a Wayland shell.

| Target | Guide | Native config |
| --- | --- | --- |
| Hyprland (Lua) | [Install Hyprland](HYPRLAND.md) | [hyprland.lua](hypr/hyprland.lua) |
| Niri | [Install Niri](NIRI.md) | [config.kdl](niri/config.kdl) |
| Sway | [Install Sway](SWAY.md) | [config](sway/config) |
| Mango | [Install Mango](MANGO.md) | [config.conf](mango/config.conf) |
| Umbriel | [Install Umbriel](UMBRIEL.md) | [config.toml](umbriel/config.toml) |
| Windows 11 (GlazeWM) | [Install on Windows](../windows/README.md) | [GlazeWM config](../windows/glazewm.yaml), [Terminal theme](../windows/serpantinum-forest.json) |

These Linux targets cover the compositors [Serpantinum officially supports](https://serpantinum.dev/).
It's not a drop-in config for unlisted window managers or for X11.

## Linux quick start

Install your compositor and [Serpantinum](https://serpantinum.dev/installation)
first. Choose a Linux mode: `hyprland`, `niri`, `sway`, `mango`, or `umbriel`.
Follow its guide above for the appropriate validator. For example, with Niri:

```sh
niri validate -c niri/config.kdl
bash install.sh niri --dry-run
bash install.sh niri
```

The installer backs up files it replaces, never swaps the currently running
session, and leaves the other compositor configs alone. To also import the
shared appearance, start Serpantinum once to generate its settings and rerun
the installer with `--shell-appearance`. Kitty and the shell appearance are
shared between Linux sessions.

The KDE installer in the parent directory is separate. Use the Windows guide
on Windows; the Bash installer is only for the Linux ports.

## What was tested

Native config validation passed on Hyprland 0.57.2, Niri 26.04, Sway 1.12,
Mango 0.19.6, and Umbriel 0.1.0. All five Linux installer modes were tested
against temporary config directories. The Windows YAML and Terminal JSON
were checked, but GlazeWM has not been launched on a Windows machine for
this port. None of these checks switched the running desktop.
