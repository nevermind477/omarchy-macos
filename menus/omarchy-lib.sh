#!/usr/bin/env bash
# Общие функции для меню Omarchy-style macOS.

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

omarchy_root() {
  local root="${OMARCHY_MACOS_ROOT:-}"
  if [ -z "$root" ] && [ -f "$HOME/.config/omarchy-macos/root" ]; then
    root="$(cat "$HOME/.config/omarchy-macos/root")"
  fi
  printf '%s\n' "${root:-$HOME/omarchy-macos}"
}

# choose "Заголовок" "Пункт 1" "Пункт 2" ...
choose() {
  local prompt="$1"
  shift
  [ "$#" -eq 0 ] && return 0
  osascript - "$prompt" "$@" <<'APPLESCRIPT' 2>/dev/null
on run argv
  set thePrompt to item 1 of argv
  set theItems to items 2 thru -1 of argv
  set chosen to choose from list theItems with prompt thePrompt with title "Omarchy" OK button name "ОК" cancel button name "Отмена"
  if chosen is false then return ""
  return item 1 of chosen
end run
APPLESCRIPT
}

confirm() {
  local message="$1"
  osascript - "$message" <<'APPLESCRIPT' 2>/dev/null
on run argv
  set msg to item 1 of argv
  try
    display dialog msg buttons {"Отмена", "Да"} default button "Да" with title "Omarchy"
    return "yes"
  on error number -128
    return "no"
  end try
end run
APPLESCRIPT
}

notify() {
  local title="$1"
  local message="$2"
  osascript -e "display notification \"${message//\"/\\\"}\" with title \"${title//\"/\\\"}\"" >/dev/null 2>&1 || true
}

open_settings() {
  open "x-apple.systempreferences:$1" >/dev/null 2>&1 || true
}

set_wallpaper() {
  local file="$1"
  [ -f "$file" ] || return 1
  osascript -e "tell application \"System Events\" to set picture of every desktop to \"${file//\"/\\\"}\"" >/dev/null 2>&1 || true
}
