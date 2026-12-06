#!/usr/bin/env bash
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

label="${INFO:-}"
if [ -z "$label" ]; then
  label="$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null || echo Finder)"
fi

sketchybar --set "${NAME:-front_app}" label="$label"
