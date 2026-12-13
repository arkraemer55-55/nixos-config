#!/usr/bin/env bash


set -euo pipefail
WALL_DIR="$HOME/nixos-config/home/wallpaper"
mkdir -p "$WALL_DIR"

if [[ "${1:-}" == "--random" ]]; then
    WALL_PATH=$(find "$WALL_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) | shuf -n 1)
else
    SELECTED=$(
        find "$WALL_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) | sort | while read -r img; do
          name=$(basename "$img")
          printf '%s\0icon\x1f%s\n' "$name" "$img"
        done | rofi -dmenu -i -p "Wallpaper" -show-icons \
            -theme-str '
              window { width: 850px; border-radius: 10px; }
              listview { columns: 4; lines: 2; spacing: 12px; }
              element { orientation: vertical; padding: 8px; border-radius: 8px; }
              element-icon { size: 150px; horizontal-align: 0.5; }
              element-text { horizontal-align: 0.5; }
              '
    )
    [ -z "${SELECTED:-}" ] && exit 0
    WALL_PATH="$WALL_DIR/$SELECTED"
fi

STATE_FILE="$HOME/.cache/last_wallpaper"
mkdir -p "$(dirname "$STATE_FILE")"
printf '%s\n' "$WALL_PATH" > "$STATE_FILE"

[ -z "${WALL_PATH:-}" ] && exit 0

matugen image -m dark --source-color-index 0 "$WALL_PATH"
pkill -USR1 nvim || true
pkill -USR2 -f ghostty || true

OLD_PIDS=$(pgrep -x swaybg || true)
nohup swaybg -i "$WALL_PATH" -m fill >/dev/null 2>&1 &
sleep 0.2
[ -n "$OLD_PIDS" ] && kill $OLD_PIDS 2>/dev/null || true

pkill -x waybar || true
systemctl --user restart waybar
hyprctl reload
