# Abyss Flow

[Download Abyss Flow 1.0 (.zip)](https://github.com/Geisinius/abyss-flow/releases/download/v1.0/abyss-flow-1.0.zip) · [Deutsch](README.de.md)

An animated wallpaper for KDE Plasma 6. Light travels along shifting contours on a black background. Qt Quick and a GLSL shader render the animation in real time. No Steam or Wallpaper Engine installation is required.

## Install

You need KDE Plasma 6 with GPU acceleration and `kpackagetool6`. Open a terminal in the folder containing the release ZIP and run:

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.0.zip"
```

Alternatively, from the root of a Git checkout:

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD"
```

Right-click the desktop, open **Desktop and Wallpaper Settings**, and choose **Abyss Flow** as the wallpaper type. Repeat for each monitor. If it doesn't appear, reopen the settings window or log out and back in.

## Customize

- **Gentle Waves** (default) lights up neighboring contours in sequence. **Free Glow** spreads highlights across the pattern. **Individual Sparks** traces single contours.
- Pick one of nine palettes or choose your own line, rim and core colors.
- Adjust speed, motion radius, line width and density, brightness, glow intensity and frame rate (5–60 FPS).
- **Auto-pause** freezes the animation when the focused window is fullscreen on any monitor. Switching focus to a normal window resumes it. Optional settings cover maximized windows and battery power. Disable “Watch windows on all screens” to check only this wallpaper's monitor. Preferences are per monitor. The battery option needs Plasma's battery module.

The interface supports English and German. The shader uses pure black (`#000000`) between the glowing lines. Randomized motion does not guarantee protection against OLED burn-in.

## Uninstall

Select another wallpaper on all monitors first.

```sh
kpackagetool6 -t Plasma/Wallpaper -r local.abyssflow
```

## Development

The compiled shader is included. After editing `contents/ui/adjustable.frag`, rebuild it with Qt 6 Shader Tools (`/usr/lib/qt6/bin/qsb` on Arch Linux):

```sh
qsb --qt6 --qsbversion 64 -o contents/ui/adjustable.frag.qsb contents/ui/adjustable.frag
```

Commit your changes, then package the release with `metadata.json` at the archive root:

```sh
git archive --format=zip -o ../abyss-flow-1.0.zip HEAD metadata.json contents LICENSE
```

Visual inspiration: [Iridescence of the Abyss on Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). This independent implementation contains no Workshop files.
