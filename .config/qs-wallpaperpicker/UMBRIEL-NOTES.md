# qs-wallpaperpicker for Umbriel + Noctalia

Built from dhrruvsharma/shell master (1af487d) with its own packaging/export.sh, after
adding three files that the export list was missing (CarouselCard, PickerOptions,
Scheme), which is why the separate qs-wallpaperpicker repo stopped at October.
It has all three designs: deck, fan, carousel (gear icon -> design).

Changes for this setup:
- settings.json: wallpaper command = `noctalia msg wallpaper-set {}`, so Noctalia draws
  the wallpaper and re-themes everything; the picker draws nothing itself.
- scripts/wallpaper-apply: matugen step removed (Noctalia does the theming).
- services/WallpaperEngine.qml: no longer re-sends last session's wallpaper at start.
- extras/noctalia/quickshell-colors.json.tmpl: Noctalia template for the picker's colours.

## Install
  cp -r qs-wallpaperpicker ~/.config/qs-wallpaperpicker
  mkdir -p ~/.local/bin ~/Pictures/wallpapers
  cp qs-wallpaperpicker/bin/qs-wallpaperpicker ~/.local/bin/   # don't run install.sh: it uses pacman/the network
  cp qs-wallpaperpicker/extras/noctalia/quickshell-colors.json.tmpl ~/.config/noctalia/templates/

Noctalia ~/.config/noctalia/config.toml:
  [theme.templates.user.wallpaperpicker]
  input_path = "$XDG_CONFIG_HOME/noctalia/templates/quickshell-colors.json.tmpl"
  output_path = "$XDG_CONFIG_HOME/qs-wallpaperpicker/colors/Colors.json"

Umbriel config.toml: add "qs-wallpaperpicker" to autostart; kbinds.toml:
  "Mod+Ctrl+W" = "spawn qs-wallpaperpicker toggle"

Needs: quickshell, qt6-multimedia, python, curl, ffmpeg, matugen (card colours only),
the Material Symbols Rounded font.
