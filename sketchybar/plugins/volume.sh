#!/usr/bin/env bash
vol="$(osascript -e 'output volume of (get volume settings)' 2>/dev/null || echo 0)"
muted="$(osascript -e 'output muted of (get volume settings)' 2>/dev/null || echo false)"

if [ "$muted" = "true" ] || [ "$vol" = "0" ]; then
  icon=""
else
  icon=""
fi

sketchybar --set "${NAME:-volume}" icon="$icon" label="${vol}%"
