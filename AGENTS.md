# AGENTS.md — инструкция для AI-агента на macOS

Ты настраиваешь Mac пользователя так, чтобы он ощущался как **Omarchy**: тайлинг, бар, тема Matte Black, меню и хоткеи. Репозиторий: `https://github.com/nevermind477/omarchy-macos`.

Читай этот файл целиком, затем `README.md` и `KEYBINDINGS.md`. Не импровизируй с путями и не перезаписывай чужие конфиги без бэкапа.

## 0. Правила

- Не отключай SIP и не ставь kext'ы.
- Не удаляй пользовательские файлы. `install.sh` сам делает бэкапы `*.bak.<timestamp>`.
- Не перезагружай и не выключай Mac без явного подтверждения пользователя.
- GUI-разрешения TCC нельзя выдать из терминала. Если шаг требует кликов — **остановись и попроси пользователя**, дай точный путь.
- После каждого этапа проверяй результат командой, а не «на веру».
- Если что-то не работает, сначала собери диагностику (`brew services list`, `aerospace list-workspaces --all`, логи), потом меняй конфиг.

## 1. Проверка окружения

```bash
sw_vers
uname -m
xcode-select -p
command -v brew
```

Нужны macOS 14+ (AeroSpace и JankyBorders), Xcode Command Line Tools, Homebrew. Если CLT нет:

```bash
xcode-select --install
```

Дождись установки и продолжи.

## 2. Клонирование

```bash
gh repo clone nevermind477/omarchy-macos ~/omarchy-macos
# или:
git clone https://github.com/nevermind477/omarchy-macos.git ~/omarchy-macos
cd ~/omarchy-macos
```

Если репозиторий уже есть — `git pull --ff-only`.

## 3. Установка

```bash
cd ~/omarchy-macos
bash install.sh
```

Скрипт:

- ставит пакеты из `Brewfile`;
- линкует конфиги в `~/.config`, `~/.aerospace.toml`, `~/.tmux.conf`;
- кладёт скрипты меню в `~/.local/bin`;
- создаёт правило Karabiner `caps-option.json`;
- добавляет `source` в `~/.zshrc`;
- ставит LazyVim starter, если `~/.config/nvim` ещё нет;
- запускает `borders` и `sketchybar`;
- применяет тему `matte-black`.

Если `brew bundle` упал — покажи пользователю ошибку и не продолжай, пока пакет не установится.

## 4. Ручные шаги (обязательно)

### 4.1. Karabiner: Caps Lock → Option

1. Открой **Karabiner-Elements**.
2. `Complex Modifications` → `Add rule`.
3. Включи правило **«Caps Lock → Option (tap = Caps Lock)»**.
4. Проверь: короткое нажатие Caps = Caps Lock, удержание + `1` = переключение воркспейса.

Файл правила: `~/.config/karabiner/assets/complex_modifications/caps-option.json`.

### 4.2. Разрешения

**System Settings → Privacy & Security → Accessibility** — включи:

- AeroSpace
- Karabiner-Elements
- borders (`/opt/homebrew/bin/borders`)
- sketchybar (`/opt/homebrew/bin/sketchybar`)
- Raycast
- Maccy
- AltTab
- superwhisper (если установлен)

**Input Monitoring** — Karabiner-Elements.

**Screen Recording** — Shottr, superwhisper (если нужен), Screenshot. Для скриншотов из меню (`Alt+Ctrl+C`) добавь в Screen Recording также **AeroSpace**.

**Automation** — при первом запуске меню macOS спросит разрешение для `osascript`/Ghostty. Разреши управление `System Events`, `Reminders`, `System Settings`.

После разрешений:

```bash
brew services restart borders sketchybar
```

### 4.3. Системные настройки

```bash
# один macOS Space; AeroSpace эмулирует воркспейсы
defaults write com.apple.spaces spans-displays -bool true

# Mission Control группирует окна по приложению
defaults write com.apple.dock expose-group-apps -bool true
defaults write com.apple.dock mru-spaces -bool false

# быстрый повтор клавиш
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g AppleKeyboardUIMode -int 3

# menu bar автоскрывается, чтобы не было двух баров
defaults write -g _HIHideMenuBar -bool true

killall Dock
killall SystemUIServer
```

После `spans-displays` нужен **logout**. Спроси пользователя и не делай logout сам.

Для `Alt+Ctrl+L` попроси включить **System Settings → Lock Screen → Require password immediately**.

Также попроси расположить мониторы в System Settings → Displays так, чтобы у каждого был свободный угол снизу: AeroSpace прячет там окна невидимых воркспейсов.

### 4.4. Горячие клавиши приложений

Попроси пользователя выставить:

| Приложение | Настройка |
|---|---|
| Raycast | горячая клавиша `Option+Space` |
| Maccy | шорткат `Option+Ctrl+V`, запуск при логине |
| AltTab | шорткат `Option+\`` (Option+Backtick) |
| superwhisper | хоткей `Option+Ctrl+X` |
| Shottr | по желанию; скриншоты можно делать через `Alt+Ctrl+C` |
| Ice | по желанию: скрыть лишние иконки в menu bar |

Почему `Option+\``: `Option+Tab` занят переключением воркспейсов AeroSpace.

## 5. Запуск AeroSpace

```bash
open -a AeroSpace
```

Проверь:

```bash
aerospace list-workspaces --all
aerospace list-monitors
```

Если AeroSpace ругается на конфиг:

```bash
aerospace reload-config
```

и покажи пользователю текст ошибки.

## 6. Проверка

```bash
brew services list | grep -E 'borders|sketchybar'
ls -l ~/.aerospace.toml ~/.config/ghostty/config ~/.config/sketchybar/sketchybarrc
ls -l ~/.local/bin | head -40
aerospace list-workspaces --all
sketchybar --query bar
```

Попроси пользователя проверить вживую:

- `Alt+Enter` — Ghostty;
- `Alt+1..0` — воркспейсы;
- `Alt+Shift+1` — перенос окна;
- `Alt+Tab` — следующий воркспейс;
- `Alt+Shift+~` — главное меню;
- `Alt+Esc` — системное меню;
- `Alt+K` — эта таблица хоткеев;
- `Alt+Ctrl+Space` — обои;
- `Alt+Shift+Ctrl+Space` — тема;
- `Alt+Ctrl+L` — lock.

## 7. Меню

Все меню — это `osascript`-диалоги (нативные, не Walker). Они вызывают те же действия, что Omarchy:

- `~/.local/bin/omarchy-menu` — главное;
- `system-menu` — lock/sleep/restart/shutdown/logout;
- `keybindings-menu` — открывает `KEYBINDINGS.md` в Ghostty через `glow`;
- `background-menu` — обои из `backgrounds/` или любой файл;
- `theme-menu` — выбор темы;
- `capture-menu` — скриншоты/запись/пипетка;
- `toggle-menu` — тема, бар, caffeinate, звук;
- `hardware-menu` — батарея, аудио, Bluetooth, Wi-Fi, настройки;
- `reminder-menu` — напоминания;
- `emoji` — системная панель эмодзи;
- `show-time`, `show-battery`, `show-weather` — уведомления.

Если меню не открывается, запусти его вручную из терминала и покажи ошибку:

```bash
~/.local/bin/omarchy-menu
```

## 8. Тема

```bash
theme-set matte-black
```

`theme-set` обновляет Ghostty, btop, Neovim (LazyVim), JankyBorders, sketchybar, обои и тёмный режим. Ghostty перечитывает конфиг по `SIGUSR2`.

Добавить тему Omarchy:

```bash
cp -R /path/to/omarchy/themes/gruvbox ~/omarchy-macos/theme/gruvbox
theme-set gruvbox
```

Нужны `colors.toml`, `neovim.lua`, `btop.theme`; `backgrounds/` — по желанию.

## 9. Диагностика

| Симптом | Что проверить |
|---|---|
| Хоткеи не работают | Karabiner-правило включено? AeroSpace в Accessibility? AeroSpace запущен? |
| Caps работает как Caps | Правило Karabiner не включено или конфликтует другое правило |
| Нет рамок окон | `borders` в Accessibility; `brew services restart borders` |
| Бар пустой/не появляется | `sketchybar --reload`; `~/.config/sketchybar/colors.sh`; PATH |
| Бар под вырезом | добавь `notch_display_height=30` в `sketchybar --bar` |
| Тема не применилась к Ghostty | `killall -SIGUSR2 ghostty`; проверь `~/.config/omarchy/current/theme/ghostty.conf` |
| Меню не открываются | запусти скрипт вручную; разреши Automation для `osascript` |
| AeroSpace не видит конфиг | `ls -l ~/.aerospace.toml`; `aerospace reload-config` |
| `Alt+←/→` ломают текст | замени стрелки на `Alt+H/J/K/L` в `aerospace.toml` |
| `Alt+Tab` не переключает приложения | это воркспейсы; AltTab должен быть на `Option+\`` |
| `theme-set: no theme` | проверь `~/.config/omarchy-macos/root` и `theme/<name>` |

## 10. Финальный чеклист

- [ ] Homebrew и все пакеты установлены.
- [ ] Karabiner: Caps → Option включён.
- [ ] Accessibility выдана всем из списка.
- [ ] `spans-displays` = true, пользователь разлогинился.
- [ ] AeroSpace запущен и видит воркспейсы.
- [ ] borders и sketchybar работают как сервисы.
- [ ] Raycast на `Option+Space`, Maccy на `Option+Ctrl+V`, AltTab на `Option+\``.
- [ ] `theme-set matte-black` применён.
- [ ] Пользователь проверил `Alt+Enter`, `Alt+1`, `Alt+Shift+~`, `Alt+K`, `Alt+Esc`.
- [ ] Пользователь знает, что `Alt+K` открывает таблицу хоткеев.
