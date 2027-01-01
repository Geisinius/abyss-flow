<h1 align="center">Abyss Flow</h1>
<p align="center">Designed for OLED · KDE Plasma 6 · Pure black background · Fullscreen auto-pause</p>

<p align="center">
  <a href="https://github.com/Geisinius/abyss-flow/releases/download/v1.3/abyss-flow-1.3.zip"><strong>Download v1.3 (.zip)</strong></a> ·
  <a href="#install">Install</a> · <a href="#palettes">Palettes</a> · <a href="README.de.md">Deutsch</a>
</p>

<p align="center"><img src="docs/abyss-flow.gif" width="864" alt="Pink and cyan waves following shifting violet contours on black"></p>

Light travels along shifting contours. Plasma renders the pattern in real time with Qt Quick and GLSL. No Steam or Wallpaper Engine required.

## Designed for OLED

- **Pure black (`#000000`).** The shader outputs zero red, green and blue between the lines and their glow, with no background tint.
- **Randomized motion.** Each screen starts at a random position. The contours drift, change direction and reshape at varying speeds. Bright highlights move with them. Only the preview GIF has a fixed loop.
- **Less time in one spot.** Motion helps spread bright areas across the panel. It cannot guarantee uniform pixel wear or eliminate burn-in. Auto-pause freezes the last frame, including on a second screen if it watches all monitors.

For a visible second screen, turn off **Watch windows on all screens** there to keep it moving while you play on the first. Lower brightness and set a display sleep timeout for long idle periods.

## Install

You need KDE Plasma 6 with GPU acceleration and `kpackagetool6`. Open a terminal in the folder containing the release ZIP and run:

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.3.zip"
```

Right-click the desktop, open **Desktop and Wallpaper Settings**, and choose **Abyss Flow** as the wallpaper type. Repeat for each monitor. If it doesn't appear, reopen the settings window or log out and back in.

**Updating?** Use `-u` instead of `-i` for an existing installation. Log out and back in if Plasma still shows the previous version.

## Palettes

| Abyss · Original | Glacier Ice | Northern Lights |
|:---:|:---:|:---:|
| ![Original](docs/original.png) | ![Glacier Ice](docs/ice.png) | ![Northern Lights](docs/aurora.png) |
| **Lava** | **Sunset** | **Cherry Blossom** |
| ![Lava](docs/lava.png) | ![Sunset](docs/sunset.png) | ![Cherry Blossom](docs/cherry.png) |
| **Amethyst** | **Amber** | **Silver** |
| ![Amethyst](docs/amethyst.png) | ![Amber](docs/amber.png) | ![Silver](docs/silver.png) |

**Defaults since 1.2:** Gentle Waves, **60% speed**, **10% motion radius**, **60% line density** and 30 FPS. Saved values take precedence. “Restore defaults” resets all options on the current screen.

The preview shows a brighter configuration: 100% speed, 13% motion radius, 150% line width, 85% line density and 145% brightness.

## Customize

<p align="center"><img src="docs/settings.png" width="620" alt="Abyss Flow controls with the preview settings"></p>

- **Gentle Waves** (default) lights up neighboring contours in sequence. **Free Glow** spreads highlights across the pattern. **Individual Sparks** traces single contours.
- Pick one of nine palettes or choose your own line, rim and core colors.
- Adjust speed, motion radius, line width and density, brightness, glow intensity and frame rate (5–60 FPS).
- **Auto-pause** freezes the animation when the focused window is fullscreen on any monitor. Switching focus to a normal window resumes it. Optional settings cover maximized windows and battery power. Disable “Watch windows on all screens” to check only this wallpaper's monitor. Preferences are per monitor. The battery option needs Plasma's battery module.

The interface supports English and German.

## Performance

Start at **30 FPS**. For borderless games that Plasma reports as maximized, enable **Active window is maximized** too.

Version 1.2 samples the moving viewport at screen size. The shader skips lighting outside the glow radius. Individual Sparks calculates contour directions on the CPU directly from the wave functions. Resolution and frame rate limits are unchanged.

**GPU time per frame** for the shader at matching settings (60/10/60) on a Radeon RX 9070 XT at 2560 × 1440:

| Mode | 1.1 | 1.2 |
|:---|---:|---:|
| Gentle Waves | 52.3 µs | 29.1 µs |
| Free Glow | 37.8 µs | 22.7 µs |
| Individual Sparks | 39.8 µs | 28.7 µs |

Isolated OpenGL timings, rotating the test order: median of 200 batches of 12 draws after 20 warm-up batches. Results depend on hardware and system load. These measurements exclude desktop compositing and do not measure power usage.

Version 1.3 passes motion from QML to the shader as four numbers, avoiding two vector constructions per frame. In an isolated Qt test with Gentle Waves at 2560 × 1440 and 30 FPS, CPU time per frame fell from 114 to 107 µs (median of eight four-second runs per version). All nine frame pairs tested had identical RGB values. Power savings remain unverified.

## Uninstall

Select another wallpaper on all monitors first.

```sh
kpackagetool6 -t Plasma/Wallpaper -r local.abyssflow
```

## Development

To install from a checkout, run `kpackagetool6 -t Plasma/Wallpaper -i "$PWD"` in the repository root.

The compiled shader is included. After editing `contents/ui/adjustable.frag`, rebuild it with Qt 6 Shader Tools (`/usr/lib/qt6/bin/qsb` on Arch Linux):

```sh
qsb --qt6 --qsbversion 64 -o contents/ui/adjustable.frag.qsb contents/ui/adjustable.frag
```

Commit your changes, then package the release with `metadata.json` at the archive root:

```sh
git archive --format=zip -o ../abyss-flow-1.3.zip HEAD metadata.json contents LICENSE LICENSE-MIT-1.0
```

Visual inspiration: [Iridescence of the Abyss on Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). This independent implementation contains no Workshop files.

## License

From version 1.1: [GPL-3.0-or-later](LICENSE). Version 1.0 remains available under the [MIT license](LICENSE-MIT-1.0).
