#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$HOME/.config"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "This installer is for macOS."
  exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Installing Xcode Command Line Tools..."
  xcode-select --install || true
  echo "Wait for the installation to finish, then run this script again."
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

echo "Installing packages from Brewfile..."
brew bundle --file="$REPO/Brewfile"

backup() {
  if [ -e "$1" ] && [ ! -L "$1" ]; then
    mv "$1" "$1.bak.$(date +%s)"
  fi
}

link() {
  mkdir -p "$(dirname "$2")"
  backup "$2"
  ln -sfn "$1" "$2"
}

echo "Linking configs..."
link "$REPO/aerospace.toml" "$HOME/.aerospace.toml"
link "$REPO/borders/bordersrc" "$CONFIG/borders/bordersrc"
link "$REPO/ghostty/config" "$CONFIG/ghostty/config"
link "$REPO/sketchybar/sketchybarrc" "$CONFIG/sketchybar/sketchybarrc"
link "$REPO/sketchybar/plugins" "$CONFIG/sketchybar/plugins"
link "$REPO/sketchybar/colors.sh" "$CONFIG/sketchybar/colors.sh"
link "$REPO/starship.toml" "$CONFIG/starship.toml"
link "$REPO/tmux/tmux.conf" "$CONFIG/tmux/tmux.conf"
link "$REPO/tmux/tmux.conf" "$HOME/.tmux.conf"
link "$REPO/zsh/omarchy.zsh" "$CONFIG/zsh/omarchy.zsh"
link "$REPO/theme/theme-set" "$HOME/.local/bin/theme-set"
link "$REPO/theme/toggle-bar" "$HOME/.local/bin/toggle-bar"
link "$REPO/KEYBINDINGS.md" "$CONFIG/omarchy/KEYBINDINGS.md"

for f in "$REPO"/menus/*; do
  [ -f "$f" ] || continue
  name="$(basename "$f")"
  if [ "$name" = "lib.sh" ]; then
    name="omarchy-lib.sh"
  fi
  link "$f" "$HOME/.local/bin/$name"
done

for d in "$REPO"/theme/*/; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  link "$d" "$CONFIG/omarchy/themes/$name"
done

mkdir -p "$CONFIG/omarchy-macos"
echo "$REPO" > "$CONFIG/omarchy-macos/root"

mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location "$HOME/Pictures/Screenshots" >/dev/null 2>&1 || true
defaults write com.apple.screencapture type png >/dev/null 2>&1 || true
killall SystemUIServer >/dev/null 2>&1 || true

mkdir -p "$HOME/.config/karabiner/assets/complex_modifications"
cat > "$HOME/.config/karabiner/assets/complex_modifications/caps-option.json" <<'JSON'
{
  "description": "Caps Lock → Option (tap = Caps Lock)",
  "manipulators": [
    {
      "type": "basic",
      "from": {
        "key_code": "caps_lock",
        "modifiers": { "optional": ["any"] }
      },
      "to": [{ "key_code": "left_option" }],
      "to_if_alone": [{ "key_code": "caps_lock" }]
    }
  ]
}
JSON

if [ ! -f "$HOME/.zshrc" ]; then
  touch "$HOME/.zshrc"
fi
if ! grep -q 'Omarchy-style shell' "$HOME/.zshrc" 2>/dev/null; then
  printf '\n# Omarchy-style shell\n[ -f "%s" ] && source "%s"\n' \
    "$CONFIG/zsh/omarchy.zsh" "$CONFIG/zsh/omarchy.zsh" >> "$HOME/.zshrc"
fi

# LazyVim starter (если ещё нет своего конфига Neovim)
if [ ! -d "$CONFIG/nvim" ]; then
  git clone https://github.com/LazyVim/starter "$CONFIG/nvim" || true
  rm -rf "$CONFIG/nvim/.git"
fi

chmod +x "$REPO/theme/theme-set" "$REPO/theme/toggle-bar"
chmod +x "$REPO"/menus/*
chmod +x "$REPO/sketchybar/sketchybarrc" "$REPO"/sketchybar/plugins/*.sh

brew services start borders >/dev/null 2>&1 || true
brew services start sketchybar >/dev/null 2>&1 || true

"$REPO/theme/theme-set" matte-black || true

cat <<'EOF'

Done.

Manual steps:
1. Karabiner-Elements: add the Caps Lock -> Option rule (see README, step 1).
2. Grant Accessibility to AeroSpace, Karabiner, borders, sketchybar, Raycast, Maccy, AltTab.
3. System Settings -> Displays: disable "Displays have separate Spaces", then log out.
4. Set Raycast to Option+Space, Maccy to Option+Ctrl+V, AltTab to Option+`.
5. Start AeroSpace and check: Alt+Enter, Alt+1..0, Alt+Tab, Alt+Shift+`, Alt+K.
6. Run: exec zsh
EOF
