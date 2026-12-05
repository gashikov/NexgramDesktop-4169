# Nexgram Desktop — карта и ограничения

База: AyuGram/AyuGramDesktop, 0f2a31b, текущий dev на момент клонирования.
До правок `git grep -in AyuGram` дал 628 строк в основном репозитории; это
не полная проверка содержимого неинициализированных подмодулей. Сохранены
лицензии, имена внутренних переменных, ссылки на исходный код, идентификаторы
совместимости и папки данных.

## Шаг 0: карта до изменений

- `Telegram/CMakeLists.txt:2574` — `output_name "AyuGram"`; имя exe.
- `Telegram/SourceFiles/core/version.h:22-24` — AppNameOld, AppName, AppFile.
- `Telegram/Resources/winrc/Telegram.rc:39,64,67` — встроенный ICO и метаданные.
- `Telegram/Resources/langs/lang.strings:8783,8841,8882,9190` — английские
  UI-строки. Русский и другие языки подтягиваются из AyuGram/Languages;
  `Telegram/SourceFiles/ayu/ayu_lang.cpp:121-124` — CDN и кэш языка.
- `Telegram/SourceFiles/ayu/ui/settings/settings_main.cpp:73,104,148-183` —
  версия, настройки, каналы и документация upstream.
- `Telegram/SourceFiles/ayu/ui/settings/settings_ayu.cpp:684,703` — заголовок
  и Ghost; `Telegram/SourceFiles/boxes/about_box.cpp:48,52,59,94` — лицензия,
  ссылка на исходный код upstream, заголовок About и канал releases.
- `Telegram/SourceFiles/core/application.cpp:1280` и
  `core/update_checker.cpp:2372` — upstream releases; `ayu/utils/rc_manager.cpp:15`
  — upstream endpoint удалённой конфигурации, отдельно от автообновления.
- `Telegram/Resources/art/icon256.ico` — иконка exe; `art/ayu/default/app.svg`
  и `app_icon.ico` — штатный значок для окна, трея и экрана входа;
  `art/logo_256*.png` — fallback-изображения. AboutBox рисует текст, а не
  отдельную картинку. `Resources/icons/tray_monochrome*.svg` — символический трей.
- Другие варианты иконок находятся в `Telegram/Resources/art/ayu/{alt,bard,
  chibi,chibi2,discord,extera,extera2,nothing,spotify,win95,yaplus}/`.
  Они **сохранены**, поэтому утверждать, что все варианты ребрендированы, нельзя.
- `Telegram/cmake/telegram_options.cmake:8-19` — CMake API ID/hash;
  `Telegram/CMakeLists.txt:2613-14` и `Telegram/SourceFiles/config.h:61-64` —
  передача в бинарник. Workflow использует secrets `TELEGRAM_API_ID`,
  `TELEGRAM_API_HASH`. Секреты защищают логи, но API hash, скомпилированный
  в распространяемый exe, нельзя считать секретом от получателя exe.
- Запрошенного `docs/building-win-x64.md` нет; фактический файл —
  `docs/building-win.md`. В нём Visual Studio 2026 с v14.44, SDK 10.0.26100.0,
  `prepare/win.bat`, `configure.bat x64`; образец Yuanixx использует Windows 2025
  и Visual Studio 2022. Совместимость этого сочетания не проверена сборкой.
- `AGENTS.md` прочитан: содержит сведения о формате, структуре сборки и
  ограничениях; Windows Release локально не запускался.

## Использованные ресурсы и размеры

- `Telegram/Resources/art/icon256.ico` и `art/ayu/default/app_icon.ico`: ICO,
  слои 16, 24, 32, 48, 64, 128, 256 px.
- `Telegram/Resources/art/ayu/default/app.svg`: вектор 1200×1200 (окно,
  стандартный цветной трей и экран входа); `art/logo_256.png` и
  `art/logo_256_no_margin.png`: 256×256 px, fallback.
- `art/icon16.png`, `icon32.png`, `icon48.png`, `icon64.png`, `icon128.png`,
  `icon256.png`, `icon512.png`: соответствующие размеры; одноимённые `@2x`
  имеют удвоенные размеры. Дополнительно `icon_green.png` и
  `icon_round512@2x.png` — 1024×1024; `iconbig_green.png` — 256×256.
- `Telegram/Resources/icons/tray_monochrome.svg`,
  `tray_monochrome_attention.svg`, `tray_monochrome_mute.svg` — вектор 16×16.

### Команды ImageMagick для Windows CMD

Из корня репозитория; готовый квадратный PNG — `%USERPROFILE%\Downloads\N.png`.
Следующая одна команда запишет все растровые размеры и оба ICO (утилита `magick`
должна быть в PATH):

```cmd
powershell -NoProfile -Command "$p='Telegram/Resources/art'; $src=\"$env:USERPROFILE/Downloads/N.png\"; foreach($n in 16,32,48,64,128,256,512){ & magick $src -resize \"$($n)x$($n)!\" \"$p/icon$n.png\"; $m=$n*2; & magick $src -resize \"$($m)x$($m)!\" \"$p/icon$n@2x.png\" }; foreach($f in 'logo_256.png','logo_256_no_margin.png','iconbig_green.png'){ & magick $src -resize 256x256! \"$p/$f\" }; foreach($f in 'icon_green.png','icon_round512@2x.png'){ & magick $src -resize 1024x1024! \"$p/$f\" }; & magick $src -define icon:auto-resize=256,128,64,48,32,24,16 \"$p/icon256.ico\"; Copy-Item \"$p/icon256.ico\" \"$p/ayu/default/app_icon.ico\" -Force"
```

Растровая команда не заменяет вектор `art/ayu/default/app.svg` и три символических
SVG трея: их нужно заменить вручную корректными SVG, сохранив геометрию и
индикаторы attention/mute. Не конвертируйте PNG в ICO, переименовывая расширение.

## Функции: только анализ источников

`ayu/ui/settings/settings_ayu.cpp:641-671` связывает `saveDeletedMessages`,
`saveMessagesHistory`, `localPremium` с getter/setter. `ayu_settings.h`:
удалённые — true, история правок — true, local premium — false,
`_ghostModeActive` — false. Ghost настраивается через отдельные send-флаги;
`ayu_settings.cpp:138` переключает их, сохраняя настройки. Проверки источников
не доказывают работу интерфейса, сети или сохранения после перезапуска.

## Сборка и распространение

Workflow не запускался. Он запланирован на Release, без updater/crash reports,
и складывает в `Nexgram-Windows-x64.zip` `Nexgram.exe`, `LICENSE`, `LEGAL`,
`SOURCE-INFO.txt`, а также обнаруженные рядом DLL и каталоги runtime plugins.
Фактическое наличие/полнота DLL и размер архива станут известны только после
успешной сборки и проверки на чистой Windows. При распространении GPL-бинарника
нужно обеспечить доступ к полному соответствующему исходному коду данной версии,
включая подмодули; ссылка на чужой upstream сама по себе этого не гарантирует.
