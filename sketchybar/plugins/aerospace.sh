#!/usr/bin/env bash
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

source "$HOME/.config/sketchybar/colors.sh"

sid="${1:-}"
[ -z "$sid" ] && exit 0

focused="$(aerospace list-workspaces --focused 2>/dev/null || true)"
count="$(aerospace list-windows --workspace "$sid" --count 2>/dev/null | tr -dc '0-9' || true)"
count="${count:-0}"

if [ "$sid" = "$focused" ]; then
  sketchybar --set "space.$sid" \
    background.color="$ACCENT" \
    icon.color="$BAR_BG"
else
  if [ "${count:-0}" -gt 0 ] 2>/dev/null; then
    sketchybar --set "space.$sid" \
      background.color=0x00000000 \
      icon.color="$FG"
  else
    sketchybar --set "space.$sid" \
      background.color=0x00000000 \
      icon.color="$DIM"
  fi
fi
