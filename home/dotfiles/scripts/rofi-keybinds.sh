#!/usr/bin/env bash
set -euo pipefail

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
if [ -z "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] && [ -d "$XDG_RUNTIME_DIR/hypr" ]; then
  sig="$(ls -1t "$XDG_RUNTIME_DIR/hypr" 2>/dev/null | head -n 1 || true)"
  [ -n "$sig" ] && export HYPRLAND_INSTANCE_SIGNATURE="$sig"
fi

# Format: "KEY_COMBO|Simple Description|Shell Command to Run"
BINDS=(
  "SUPER + Return|Open Terminal|ghostty &"
  "SUPER + Q|Open Terminal|ghostty &"
  "ALT + Return|Open Terminal|ghostty &"
  "ALT + Q|Open Terminal|ghostty &"
  "SUPER + Space|Open App Launcher|rofi -show drun &"
  "ALT + Space|Open App Launcher|rofi -show drun &"
  "SUPER + W|Close Window|hyprctl dispatch 'hl.dsp.window.close()'"
  "ALT + W|Close Window|hyprctl dispatch 'hl.dsp.window.close()'"
  "SUPER + M|Exit Hyprland|hyprctl dispatch 'hl.dsp.exit()'"
  "SUPER + B|Open Browser|chromium &"
  "SUPER + T|Wallpaper Picker|/home/andrew/nixos-config/home/dotfiles/scripts/wallpaper-picker.sh &"
  "SUPER + F|Toggle Fullscreen|hyprctl dispatch 'hl.dsp.window.fullscreen()'"
  "SUPER + ALT + K|Keybind Picker|/home/andrew/nixos-config/home/dotfiles/scripts/rofi-keybinds.sh &"
  "SUPER + h|Window Focus Left|sleep 0.05 && hyprctl dispatch 'hl.dsp.focus({ direction = \"l\" })'"
  "SUPER + j|Window Focus Down|sleep 0.05 && hyprctl dispatch 'hl.dsp.focus({ direction = \"d\" })'"
  "SUPER + k|Window Focus Up|sleep 0.05 && hyprctl dispatch 'hl.dsp.focus({ direction = \"u\" })'"
  "SUPER + l|Window Focus Right|sleep 0.05 && hyprctl dispatch 'hl.dsp.focus({ direction = \"r\" })'"
  "SUPER + y|Switch to Workspace 1|hyprctl dispatch 'hl.dsp.focus({ workspace = 1 })'"
  "SUPER + u|Switch to Workspace 2|hyprctl dispatch 'hl.dsp.focus({ workspace = 2 })'"
  "SUPER + i|Switch to Workspace 3|hyprctl dispatch 'hl.dsp.focus({ workspace = 3 })'"
  "SUPER + o|Switch to Workspace 4|hyprctl dispatch 'hl.dsp.focus({ workspace = 4 })'"
  "SUPER + p|Switch to Workspace 5|hyprctl dispatch 'hl.dsp.focus({ workspace = 5 })'"
  "SUPER + SHIFT + Y|Move Window to Workspace 1|sleep 0.05 && hyprctl dispatch 'hl.dsp.window.move({ workspace = 1 })'"
  "SUPER + SHIFT + U|Move Window to Workspace 2|sleep 0.05 && hyprctl dispatch 'hl.dsp.window.move({ workspace = 2 })'"
  "SUPER + SHIFT + I|Move Window to Workspace 3|sleep 0.05 && hyprctl dispatch 'hl.dsp.window.move({ workspace = 3 })'"
  "SUPER + SHIFT + O|Move Window to Workspace 4|sleep 0.05 && hyprctl dispatch 'hl.dsp.window.move({ workspace = 4 })'"
)

active_combos="$(
  hyprctl binds -j | jq -r '
    .[] |
    (.modmask // 0) as $m |
    (.key // "") as $k |
    (
      [
        (if (($m / 64 | floor) % 2) == 1 then "SUPER" else empty end),
        (if (($m / 8 | floor) % 2) == 1 then "ALT" else empty end),
        (if (($m / 4 | floor) % 2) == 1 then "CTRL" else empty end),
        (if ($m % 2) == 1 then "SHIFT" else empty end)
      ] | join(" + ")
    ) as $mods |
    if $mods == "" then $k else ($mods + " + " + $k) end
  ' | sort -u
)"

menu=""
for entry in "${BINDS[@]}"; do
  combo="${entry%%|*}"
  rest="${entry#*|}"
  label="${rest%%|*}"
  cmd="${rest#*|}"

  if printf '%s\n' "$active_combos" | grep -Fxq "$combo"; then
    menu+="$(printf '%-22s  —  %s\t%s' "$combo" "$label" "$cmd")"$'\n'
  fi
done

selection="$(printf '%s' "$menu" | rofi -dmenu -i -p "Keybinds")"
[ -n "$selection" ] || exit 0

cmd="$(printf '%s' "$selection" | awk -F'\t' '{print $2}')"
eval "$cmd"
