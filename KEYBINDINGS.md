# Хоткеи Omarchy-style macOS

`SUPER` в Omarchy = **Caps Lock** (через Karabiner он превращается в Option).
`ALT` = физический Option.

Коротко: нажми `Alt+K`, чтобы открыть этот файл в Ghostty.

## Запуск приложений

| Действие | macOS | Omarchy |
|---|---|---|
| Терминал | `Alt+Enter` | `SUPER+Return` |
| tmux | `Alt+Ctrl+Enter` | `SUPER+Alt+Return` |
| Браузер | `Alt+Shift+Enter` | `SUPER+Shift+Return` |
| Finder | `Alt+Shift+F` | `SUPER+Shift+F` |
| yazi | `Alt+Shift+Y` | `SUPER+Shift+F` (file manager) |
| Neovim | `Alt+Shift+N` | `SUPER+Shift+N` |
| Music | `Alt+Shift+M` | `SUPER+Shift+M` |
| Calendar | `Alt+Shift+C` | `SUPER+Shift+C` |
| Mail | `Alt+Shift+E` | `SUPER+Shift+E` |
| Photos | `Alt+Shift+P` | `SUPER+Shift+P` |
| Raycast | `Alt+Space` | `SUPER+Space` |

`Alt+Space` обрабатывает сам Raycast: в его настройках назначь горячую клавишу `Option+Space`.

## Окна

| Действие | macOS | Примечание |
|---|---|---|
| Закрыть окно | `Alt+W` | |
| Закрыть все, кроме активного | `Ctrl+Alt+Backspace` | в Omarchy `Ctrl+Alt+Delete` |
| Разделить окно | `Alt+J` | |
| Floating / tiling | `Alt+T` | |
| Fullscreen | `Alt+F` | |
| Tiled fullscreen | `Alt+Ctrl+F` | приближение |
| Вытащить окно | `Alt+O` | приближение: делает floating |
| Сменить layout | `Alt+L` | циклически tiles → horizontal → vertical |
| Pseudo-tiling | — | в AeroSpace нет |
| Группы окон | — | в AeroSpace нет |

## Фокус и обмен окон

| Действие | macOS |
|---|---|
| Фокус влево/вниз/вверх/вправо | `Alt+←/↓/↑/→` |
| Поменять окна местами | `Alt+Shift+←/↓/↑/→` |
| Ресайз по ширине | `Alt+-` / `Alt+=` |
| Ресайз по высоте | `Alt+Shift+-` / `Alt+Shift+=` |

Если `Option+←/→` нужны для перехода по словам в тексте, закомментируй бинды на стрелках в `aerospace.toml` и раскомментируй vim-вариант: `Alt+H/J/K/L` и `Alt+Shift+H/J/K/L`.

## Воркспейсы

| Действие | macOS |
|---|---|
| Воркспейс 1–10 | `Alt+1..0` |
| Перенести окно и перейти | `Alt+Shift+1..0` |
| Перенести окно молча | `Alt+Ctrl+Shift+1..0` |
| Скретчпад | `Alt+S` |
| Перенести окно в скретчпад | `Alt+Shift+S` |
| Следующий / предыдущий воркспейс | `Alt+Tab` / `Alt+Shift+Tab` |
| Бывший воркспейс | `Alt+Ctrl+Tab` |
| Переместить воркспейс на монитор | `Alt+Ctrl+Shift+←/↓/↑/→` |
| Фокус на следующий / предыдущий монитор | `Ctrl+Cmd+Tab` / `Ctrl+Cmd+Shift+Tab` |

В Omarchy перенос воркспейса — `SUPER+Shift+Alt+arrows`, а мониторы — `Ctrl+Alt+Tab`. На macOS слой `SUPER+Alt` физически совпадает с `SUPER`, а `Ctrl+Alt+Tab` конфликтует с «бывшим воркспейсом», поэтому chords заменены.

## Меню Omarchy

| Меню | macOS | Omarchy |
|---|---|---|
| Главное меню | `Alt+Shift+~` | `SUPER+Alt+Space` |
| Система | `Alt+Esc` | `SUPER+Esc` |
| Клавиши | `Alt+K` | `SUPER+K` |
| Скрыть/показать бар | `Alt+Shift+Space` | `SUPER+Shift+Space` |
| Обои | `Alt+Ctrl+Space` | `SUPER+Ctrl+Space` |
| Тема | `Alt+Shift+Ctrl+Space` | `SUPER+Shift+Ctrl+Space` |
| Скриншот | `Alt+Ctrl+C` | `SUPER+Ctrl+C` |
| Переключатели | `Alt+Ctrl+O` | `SUPER+Ctrl+O` |
| Железо | `Alt+Ctrl+H` | `SUPER+Ctrl+H` |
| Аудио | `Alt+Ctrl+A` | `SUPER+Ctrl+A` |
| Эмодзи | `Alt+Ctrl+E` | `SUPER+Ctrl+E` |
| Bluetooth | `Alt+Ctrl+B` | `SUPER+Ctrl+B` |
| Wi-Fi | `Alt+Ctrl+W` | `SUPER+Ctrl+W` |
| btop | `Alt+Ctrl+T` | `SUPER+Ctrl+T` |
| Lock | `Alt+Ctrl+L` | `SUPER+Ctrl+L` |
| Не давать Mac уснуть | `Alt+Ctrl+I` | `SUPER+Ctrl+I` |
| Напоминания | `Alt+Ctrl+R` | `SUPER+Ctrl+R` |
| Показать напоминания | `Alt+Ctrl+Shift+R` | `SUPER+Ctrl+Alt+R` |
| Время | `Alt+Ctrl+Shift+T` | `SUPER+Ctrl+Alt+T` |
| Батарея | `Alt+Ctrl+Shift+B` | `SUPER+Ctrl+Alt+B` |
| Погода | `Alt+Ctrl+Shift+W` | `SUPER+Ctrl+Alt+W` |
| Диктовка | `Alt+Ctrl+X` | `SUPER+Ctrl+X` |
| Перезагрузить конфиг AeroSpace | `Alt+Shift+R` | — |

`Alt+Ctrl+X` не перехватывается AeroSpace — его обрабатывает сам superwhisper.

## Буфер обмена

| Действие | macOS |
|---|---|
| Копировать / вставить / вырезать | `Cmd+C` / `Cmd+V` / `Cmd+X` |
| Менеджер буфера (Maccy) | назначь в Maccy `Option+Ctrl+V` |
| Эмодзи | `Alt+Ctrl+E` или `Ctrl+Cmd+Space` |

В Omarchy `SUPER+C/V/X` отправляют `Ctrl+Insert/Shift+Insert/Ctrl+X`. На macOS нативные `Cmd+C/V/X` работают во всех приложениях, поэтому эти бинды не перехватываются.

## Скриншоты и запись

| Действие | macOS |
|---|---|
| Область | `Cmd+Shift+4` или `Alt+Ctrl+C` → «Область» |
| Окно | `Cmd+Shift+4`, затем `Space` |
| Весь экран | `Cmd+Shift+3` |
| Запись экрана | `Cmd+Shift+5` |
| Пипетка | `Alt+Ctrl+C` → «Пипетка» |
| OCR | Live Text: выдели текст на скриншоте в Preview |

Скриншоты сохраняются в `~/Pictures/Screenshots`.

## Медиа и система

| Действие | macOS |
|---|---|
| Громкость / яркость / play | штатные F-клавиши |
| Точная регулировка | `Option+Shift` + клавиша громкости/яркости |
| Переключение приложений | `Cmd+Tab` (системный) или AltTab на `Option+\`` |
| Lock | `Alt+Ctrl+L` |

## Чего нет на macOS

Эти вещи из Omarchy не имеют прямого аналога в AeroSpace/macOS:

- pseudo-tiling и группы окон;
- toggle прозрачности/гэпов/квадратного аспекта;
- Night Shift по хоткею (есть в System Settings);
- переключение встроенного дисплея и mirroring;
- зум курсора Hyprland;
- OCR-скриншот и транскодирование;
- очистка напоминаний;
- cycle monitor scaling.

Для части из них можно добавить отдельные утилиты, но это уже за пределами базового набора.
