# Windows 11: Serpantinum-inspired desktop

GlazeWM ports the tiling, ten workspaces, compact gaps, and blue/forest borders.
Windows Terminal gets a matching **Serpantinum Forest** palette. Explorer, Start,
the taskbar, and the login setup stay in place. Serpantinum itself is a Wayland
shell: its Linux widgets and compositor blur don't carry over.

## 1. Install the tools

Install [GlazeWM](https://github.com/glzr-io/glazewm/releases) (this config
targets v3.10.1), or use Winget. Install
[Windows Terminal](https://learn.microsoft.com/en-us/windows/terminal/install)
if you don't already have it. Use Windows 11 for colored borders and rounded
corners. Zebar is optional and isn't started by this config.

~~~powershell
winget install GlazeWM
~~~

## 2. Try the config without replacing yours

Clone this repo’s `hyprland-niri` branch or download it from GitHub. In
PowerShell, open the repo’s `windows` directory. Exit any running GlazeWM
from its notification-area icon, then run:

~~~powershell
glazewm.exe start --config="$((Resolve-Path .\glazewm.yaml).Path)"
~~~

On systems where the executable isn't on PATH, use its full path. Test by
opening two regular windows, changing focus, and switching workspaces. If
a shortcut conflicts with another app or with AltGr, change it in the YAML
and reload.

If you like the port, exit GlazeWM and back up and replace its default config:

~~~powershell
$dir = Join-Path $HOME '.glzr\glazewm'
$target = Join-Path $dir 'config.yaml'
New-Item -ItemType Directory -Force -Path $dir | Out-Null
if (Test-Path $target) {
    $backup = "$target.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss-fff')"
    Copy-Item -LiteralPath $target -Destination $backup -ErrorAction Stop
    Write-Host "Backed up original config to $backup"
}
Copy-Item -LiteralPath .\glazewm.yaml -Destination $target -Force
~~~

Start GlazeWM normally again. This doesn't change startup settings.

## 3. Add the Terminal palette

This [settings fragment](https://learn.microsoft.com/en-us/windows/terminal/json-fragment-extensions)
doesn't replace your existing profiles or settings:

~~~powershell
$fragments = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows Terminal\Fragments\SerpantinumForest'
New-Item -ItemType Directory -Force -Path $fragments | Out-Null
Copy-Item -LiteralPath .\serpantinum-forest.json -Destination $fragments -Force
~~~

Reopen Windows Terminal. Under **Settings → your profile → Appearance** set
**Color scheme** to **Serpantinum Forest**. JetBrains Mono is optional.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| Ctrl+Alt+Enter / E | Windows Terminal / File Explorer |
| Ctrl+Alt+arrows | Focus a window |
| Ctrl+Alt+Shift+arrows | Move a window |
| Ctrl+Alt+1–0 | Focus workspace 1–10 |
| Ctrl+Alt+Shift+1–0 | Move window to workspace 1–10 |
| Ctrl+Alt+F / Ctrl+Alt+Shift+F | Maximize / float toggle |
| Ctrl+Alt+V / Q | Change split direction / close focused window |
| Ctrl+Alt+Shift+R / P / Q | Reload / pause / exit GlazeWM |

## Roll back

- **Trial from the repo:** exit GlazeWM from its notification-area icon and
  start it normally with your original config.
- **Installed config:** exit, restore the exact backup to config.yaml, and
  restart GlazeWM. If there was no original config, rename config.yaml and
  let GlazeWM create a default on its next normal launch.
- **Terminal palette:** switch profiles to another scheme first, then rename
  only the added file to serpantinum-forest.json.disabled and reopen Terminal.

See the [upstream example configuration](https://github.com/glzr-io/glazewm/blob/v3.10.1/resources/assets/sample-config.yaml)
for more GlazeWM options.
