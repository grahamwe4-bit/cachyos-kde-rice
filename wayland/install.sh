#!/usr/bin/env bash
set -euo pipefail

usage() {
    printf '%s\n' 'Usage: bash install.sh {hyprland|niri|sway|mango|umbriel} [--dry-run] [--shell-appearance]'
}

[[ $# -gt 0 ]] || { usage >&2; exit 2; }
mode=$1
shift
dry=0
appearance=0
case "$mode" in
    hyprland) configs=(hypr/hyprland.lua hypr/config/{autostart,cachyos-rice,env,keybinds,monitors,settings,variables}.lua) ;;
    niri) configs=(niri/config.kdl) ;;
    sway) configs=(sway/config) ;;
    mango) configs=(mango/config.conf) ;;
    umbriel) configs=(umbriel/config.toml) ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
esac
for arg in "$@"; do
    case "$arg" in
        --dry-run) dry=1 ;;
        --shell-appearance) appearance=1 ;;
        *) usage >&2; exit 2 ;;
    esac
done
src=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cfg=${XDG_CONFIG_HOME:-"$HOME/.config"}
state=${XDG_STATE_HOME:-"$HOME/.local/state"}
backup=
configs+=(kitty/kitty.conf kitty/themes/serpantinum.conf)
if (( appearance )); then
    target="$cfg/serpantinum/settings.json"
    [[ -f "$target" && ! -L "$target" ]] || {
        printf '%s\n' 'Start Serpantinum once before using --shell-appearance.' >&2
        exit 1
    }
    python3 -m json.tool "$target" >/dev/null
fi

back_up() {
    local rel=$1 old="$cfg/$1"
    [[ -e "$old" || -L "$old" ]] || return 0
    if [[ -z "$backup" ]]; then
        install -d -- "$state/wayland-rice/backups"
        backup=$(mktemp -d -- "$state/wayland-rice/backups/$mode.XXXXXXXX")
    fi
    install -d -- "$backup/$(dirname -- "$rel")"
    cp -a -- "$old" "$backup/$rel"
}

for rel in "${configs[@]}"; do
    [[ -f "$src/$rel" ]] || { printf 'Missing source file: %s\n' "$src/$rel" >&2; exit 1; }
    if [[ -L "$cfg/$rel" || -d "$cfg/$rel" ]]; then
        printf 'Refusing to replace a symbolic link or directory: %s\n' "$cfg/$rel" >&2
        exit 1
    fi
    printf 'Install %s\n' "$cfg/$rel"
done
if (( appearance )); then
    printf 'Merge shell appearance into %s\n' "$target"
fi
(( dry )) && exit 0

for rel in "${configs[@]}"; do back_up "$rel"; done
if (( appearance )); then back_up "serpantinum/settings.json"; fi
for rel in "${configs[@]}"; do install -Dm644 -- "$src/$rel" "$cfg/$rel"; done
if (( appearance )); then
    python3 - "$target" "$src/serpantinum/appearance.json" <<'PY'
import json
from pathlib import Path
import sys

target, source = map(Path, sys.argv[1:])
original = json.loads(target.read_text())
appearance = json.loads(source.read_text())
for section, options in appearance.items():
    original.setdefault(section, {}).update(options)
target.write_text(json.dumps(original, indent=2) + "\n")
PY
fi
if [[ -n "$backup" ]]; then printf 'Backups: %s\n' "$backup"; fi
printf '%s\n' 'Done. No compositor process was restarted.'
