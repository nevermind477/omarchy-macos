#!/usr/bin/env bash
app="$(osascript -e 'tell application "System Events" to get name of first application process whose frontmost is true' 2>/dev/null || echo "Finder")"
sketchybar --set "${NAME:-front_app}" label="$app"
