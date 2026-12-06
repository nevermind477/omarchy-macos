#!/usr/bin/env bash
pct="$(pmset -g batt | grep -Eo '[0-9]+%' | head -n1)"
[ -z "$pct" ] && pct="?"

if pmset -g batt | grep -q 'AC Power'; then
  icon=""
else
  icon=""
fi

sketchybar --set "${NAME:-battery}" icon="$icon" label="$pct"
