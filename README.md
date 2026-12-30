# umbriel-dots

My [Umbriel](https://github.com/noctalia-dev/umbriel) + [Noctalia](https://github.com/noctalia-dev/noctalia) rice.

Link to Wallpapers [Wallpapers](https://github.com/ooNyxoo/Walls)

https://github.com/user-attachments/assets/7f5c2ffc-c8f8-43ac-a49f-72d309b41ddf

## What's inside

| Piece | Location | Keybind |
|---|---|---|
| Trie launcher | `.config/quickshell/dhr-launcher` | Mod+Space |
| Screenshot tool | `.config/quickshell/yorha-shot` | Mod+Shift+S |
| Equaliser | `.config/quickshell/serp-eq` | Mod+Shift+M |
| Wallpaper picker | `.config/qs-wallpaperpicker`, `.local/bin` | Mod+P |
| Shaders (crows, plasma flow, elastic drag) | `.config/umbriel/shaders` | |
| Card-suit workspaces | `.config/umbriel/workspace.toml` | Mod+1 to 4 |

## Dependencies

- umbriel, noctalia, quickshell, kitty
- grim, imagemagick, wl-clipboard, libnotify (screenshot tool)
- python, ttf-material-symbols-variable (launcher)
- qt6-multimedia, curl, ffmpeg, matugen (wallpaper picker)
- Fonts: Audiowide, Titan One

My keybinds and autostart also open my own apps (Obsidian, KDE Connect, Brave, Zen and others). Change or remove those lines.

## Install

**Back up your configs first.** These commands overwrite files with the same names.

```bash
git clone https://github.com/ooNyxoo/umbriel-dots
cd umbriel-dots
mkdir -p ~/.config ~/.local/bin ~/.local/state/noctalia
cp -r .config/. ~/.config/
cp .local/bin/qs-wallpaperpicker ~/.local/bin/
cp noctalia-gui-settings.toml ~/.local/state/noctalia/settings.toml
```

Then:

1. Replace my home folder with yours:
   ```bash
   sed -i "s|/home/nyx|$HOME|g" ~/.config/umbriel/*.toml ~/.local/state/noctalia/settings.toml
   ```
2. Optional: the scratchpad drop animation uses the [community shaders](https://github.com/noctalia-dev/community-umbriel-shaders) and is commented out. To turn it on, follow the note in `config.toml`.
3. Install the equaliser's audio daemon:
   ```bash
   bash ~/.config/quickshell/serp-eq/install-audio.sh
   ```
4. Check `outputs.toml` and the `[output.eDP-1]` block in `config.toml`. They're set for my display.
5. Put wallpapers in `~/Wallpapers`.

## Credits

- Launcher and wallpaper picker: ported from [dhrruvsharma/shell](https://github.com/dhrruvsharma/shell) (GPL-3.0)
- Equaliser: from ilyamiro's Serpantinum, audio by [serpantinum-audio](https://github.com/ilyamiro/serpantinum-audio). See `serp-eq/LICENSE.md`
- Shaders: [community-umbriel-shaders](https://github.com/noctalia-dev/community-umbriel-shaders)
