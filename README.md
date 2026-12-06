# Omarchy-style macOS

Готовый набор конфигов, чтобы macOS ощущалась как [Omarchy](https://github.com/omacom/omarchy): AeroSpace вместо Hyprland, sketchybar вместо Waybar, Ghostty, Raycast, тема **Matte Black**, меню Omarchy и полный набор хоткеев.

Репозиторий: `https://github.com/nevermind477/omarchy-macos`

## Что внутри

```
Brewfile                  # пакеты и приложения
aerospace.toml            # тайлинг, воркспейсы, хоткеи
borders/bordersrc         # цветные рамки окон
ghostty/config            # терминал
sketchybar/               # бар: воркспейсы 1–10/S, приложение, часы, батарея, звук
zsh/omarchy.zsh           # starship, zoxide, fzf, eza/bat-алиасы
starship.toml             # промпт из Omarchy
tmux/tmux.conf            # tmux из Omarchy
theme/matte-black/        # colors.toml, neovim.lua, btop.theme
theme/theme-set           # применение темы
theme/toggle-bar          # скрыть/показать бар
menus/                    # системные меню Omarchy (osascript)
backgrounds/              # обои Matte Black
KEYBINDINGS.md            # полная таблица хоткеев
AGENTS.md                 # инструкция для AI-агента на macOS
SETUP_PROMPT.md           # готовый промпт для агента
install.sh                # установка, симлинки, сервисы
```

## Быстрая установка

```bash
gh repo clone nevermind477/omarchy-macos ~/omarchy-macos
cd ~/omarchy-macos
bash install.sh
```

Или через AI-агента: скопируй `SETUP_PROMPT.md` в агента, который умеет работать в терминале на Mac.

Скрипт поставит Homebrew-пакеты, разложит симлинки, создаст правило Karabiner, поставит LazyVim starter, запустит `borders` и `sketchybar`, применит Matte Black.

## Ручные шаги

### 1. Karabiner: Caps Lock → Option

`install.sh` создаёт `~/.config/karabiner/assets/complex_modifications/caps-option.json`.

Открой **Karabiner-Elements → Complex Modifications → Add rule** и включи **«Caps Lock → Option (tap = Caps Lock)»**.

Почему Option: на SUPER в Omarchy три слоя (`SUPER+Shift`, `SUPER+Ctrl`, `SUPER+Alt`). Caps → Option оставляет свободными Shift, Ctrl и Cmd. Слой `SUPER+Alt` физически совпадает с `SUPER`, поэтому несколько редких биндов перенесены на `SUPER+Ctrl+Shift` (см. `KEYBINDINGS.md`).

Минус: `Option+←/→` в тексте двигает по словам, а AeroSpace забирает их на фокус окон. Если мешает — в `aerospace.toml` закомментируй стрелки и раскомментируй vim-вариант `Alt+H/J/K/L`.

### 2. Разрешения

**System Settings → Privacy & Security → Accessibility**:

- AeroSpace
- Karabiner-Elements
- borders
- sketchybar
- Raycast
- Maccy
- AltTab
- superwhisper (если установлен)

Karabiner также нужен **Input Monitoring**, Shottr — **Screen Recording**. При первом запуске меню разреши Automation для `osascript`/Ghostty.

```bash
brew services restart borders sketchybar
```

### 3. Настройки macOS под AeroSpace

```bash
defaults write com.apple.spaces spans-displays -bool true
defaults write com.apple.dock expose-group-apps -bool true
defaults write com.apple.dock mru-spaces -bool false
defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g AppleKeyboardUIMode -int 3
defaults write -g _HIHideMenuBar -bool true
killall Dock
killall SystemUIServer
```

После `spans-displays` нужен **logout**. Расположи мониторы так, чтобы у каждого был свободный угол снизу: AeroSpace прячет там окна невидимых воркспейсов.

Для `Alt+Ctrl+L` включи **System Settings → Lock Screen → Require password immediately** — иначе экран просто погаснет без блокировки.

`_HIHideMenuBar` убирает нативный menu bar, чтобы не было двух баров. Если хочешь оставить его видимым, поставь `y_offset=24` в `sketchybarrc`.

### 4. Хоткеи приложений

| Приложение | Настройка |
|---|---|
| Raycast | `Option+Space` |
| Maccy | `Option+Ctrl+V` |
| AltTab | `Option+\`` (Option+Backtick) |
| superwhisper | `Option+Ctrl+X` |
| Ice | по желанию, чтобы скрыть лишние иконки |

`Option+Tab` занят воркспейсами AeroSpace, поэтому AltTab — на `Option+\``.

### 5. Запуск

```bash
open -a AeroSpace
```

Проверь `Alt+Enter` (Ghostty), `Alt+1..0` (воркспейсы), `Alt+Tab` (следующий воркспейс), `Alt+K` (таблица хоткеев).

## Хоткеи

Полная таблица — в `KEYBINDINGS.md`, она же открывается по `Alt+K`.

| Действие | Клавиши |
|---|---|
| Терминал | `Alt+Enter` |
| tmux | `Alt+Ctrl+Enter` |
| Браузер | `Alt+Shift+Enter` |
| Finder | `Alt+Shift+F` |
| Закрыть окно | `Alt+W` |
| Фокус | `Alt+←/→/↑/↓` |
| Поменять окна | `Alt+Shift+←/→/↑/↓` |
| Воркспейс 1–10 | `Alt+1..0` |
| Перенести окно | `Alt+Shift+1..0` |
| Молчаливый перенос | `Alt+Ctrl+Shift+1..0` |
| Скретчпад | `Alt+S`, перенос — `Alt+Shift+S` |
| Следующий/предыдущий воркспейс | `Alt+Tab` / `Alt+Shift+Tab` |
| Floating / fullscreen / split | `Alt+T` / `Alt+F` / `Alt+J` |
| Главное меню | `Alt+Shift+~` |
| Системное меню | `Alt+Esc` |
| Клавиши | `Alt+K` |
| Обои | `Alt+Ctrl+Space` |
| Тема | `Alt+Shift+Ctrl+Space` |
| Скрыть бар | `Alt+Shift+Space` |
| Lock | `Alt+Ctrl+L` |
| btop | `Alt+Ctrl+T` |
| Скриншот | `Alt+Ctrl+C` |
| Эмодзи | `Alt+Ctrl+E` |

## Меню Omarchy

Меню — это нативные `osascript`-диалоги; они вызывают те же действия, что Omarchy.

- `Alt+Shift+~` — главное меню: приложения, тема, обои, система, скриншот, запись, аудио, Bluetooth, Wi-Fi, железо, клавиши, напоминания.
- `Alt+Esc` — система: lock, sleep, restart, shutdown, logout.
- `Alt+K` — таблица хоткеев в Ghostty.
- `Alt+Ctrl+Space` — обои (Matte Black, случайные, выбрать файл).
- `Alt+Shift+Ctrl+Space` — тема.
- `Alt+Ctrl+C` — скриншот/запись/пипетка.
- `Alt+Ctrl+O` — переключатели: тема, бар, caffeinate, звук.
- `Alt+Ctrl+H` — железо: батарея, аудио, Bluetooth, Wi-Fi, настройки.
- `Alt+Ctrl+R` — напоминания.
- `Alt+Ctrl+Shift+T/B/W` — время, батарея, погода.

## Темы

Сейчас стоит Matte Black: фон `#121212`, акцент `#e68e0d`.

```bash
theme-set matte-black
```

Или `Alt+Shift+Ctrl+Space` — выбор темы.

`theme-set` обновляет Ghostty, btop, Neovim (LazyVim), JankyBorders, sketchybar, обои и тёмный режим.

Добавить тему Omarchy:

```bash
cp -R /path/to/omarchy/themes/gruvbox ~/omarchy-macos/theme/gruvbox
theme-set gruvbox
```

Нужны `colors.toml`, `neovim.lua`, `btop.theme`; `backgrounds/` — по желанию.

## Что не 1:1

- Анимаций Hyprland нет: AeroSpace переключает окна рывком.
- Pseudo-tiling, группы окон и настоящий scratchpad не поддерживаются — скретчпад эмулируется воркспейсом `S`.
- Слой `SUPER+Alt` физически совпадает с `SUPER`; редкие бинды перенесены на `SUPER+Ctrl+Shift`.
- `Alt+Tab` в Omarchy переключает приложения; здесь он занят воркспейсами, AltTab — на `Option+\``.
- `Alt+←/→` забирают переход по словам в текстовых полях (лечится vim-биндами).
- Прозрачность и блюр — только у Ghostty.
- Некоторые приложения (Adobe, Electron, игры) придётся флоатить через `on-window-detected` в `aerospace.toml` — примеры для System Settings, Calculator и Activity Monitor уже есть.
- Меню — нативные диалоги macOS, а не Walker/rofi.
- Нет toggle прозрачности/гэпов, Night Shift по хоткею, переключения встроенного дисплея, OCR-скриншота и транскодирования.

## Для AI-агента

В репозитории лежит `AGENTS.md` — пошаговая инструкция для агента на macOS: проверки, установка, GUI-разрешения, defaults, проверка, диагностика и финальный чеклист. `SETUP_PROMPT.md` — готовый текст, который можно скопировать агенту.
