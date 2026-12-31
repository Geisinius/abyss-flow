<h1 align="center">Abyss Flow</h1>
<p align="center">Designed for OLED · KDE Plasma 6 · Pure black background · Fullscreen auto-pause</p>

<p align="center">
  <a href="https://github.com/Geisinius/abyss-flow/releases/download/v1.1/abyss-flow-1.1.zip"><strong>Download v1.1 (.zip)</strong></a> ·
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
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.1.zip"
```

Right-click the desktop, open **Desktop and Wallpaper Settings**, and choose **Abyss Flow** as the wallpaper type. Repeat for each monitor. If it doesn't appear, reopen the settings window or log out and back in.

## Palettes

| Abyss · Original | Glacier Ice | Northern Lights |
|:---:|:---:|:---:|
| ![Original](docs/original.png) | ![Glacier Ice](docs/ice.png) | ![Northern Lights](docs/aurora.png) |
| **Lava** | **Sunset** | **Cherry Blossom** |
| ![Lava](docs/lava.png) | ![Sunset](docs/sunset.png) | ![Cherry Blossom](docs/cherry.png) |
| **Amethyst** | **Amber** | **Silver** |
| ![Amethyst](docs/amethyst.png) | ![Amber](docs/amber.png) | ![Silver](docs/silver.png) |

To match the preview, choose **Gentle Waves**, set line width to **150%**, density to **85%** and brightness to **145%**.

## Customize

<p align="center"><img src="docs/settings.png" width="620" alt="Abyss Flow controls with the preview settings"></p>

- **Gentle Waves** (default) lights up neighboring contours in sequence. **Free Glow** spreads highlights across the pattern. **Individual Sparks** traces single contours.
- Pick one of nine palettes or choose your own line, rim and core colors.
- Adjust speed, motion radius, line width and density, brightness, glow intensity and frame rate (5–60 FPS).
- **Auto-pause** freezes the animation when the focused window is fullscreen on any monitor. Switching focus to a normal window resumes it. Optional settings cover maximized windows and battery power. Disable “Watch windows on all screens” to check only this wallpaper's monitor. Preferences are per monitor. The battery option needs Plasma's battery module.

The interface supports English and German.

## Performance

Start at **30 FPS**. For borderless games that Plasma reports as maximized, enable **Active window is maximized** too.

| State | Frames per second | GPU graphics engine time |
|:---|---:|---:|
| Gentle Waves | 30.2 | 0.21% |
| Paused | 0 | <0.01% |

One isolated Qt Quick offscreen test at 2560 × 1440 on a Radeon RX 9070 XT, with default settings. Each row covers five seconds. GPU figures are the test process's DRM graphics engine time divided by elapsed time. The test excludes desktop compositing and does not measure game FPS.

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
git archive --format=zip -o ../abyss-flow-1.1.zip HEAD metadata.json contents LICENSE LICENSE-MIT-1.0
```

Visual inspiration: [Iridescence of the Abyss on Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). This independent implementation contains no Workshop files.

## License

From version 1.1: [GPL-3.0-or-later](LICENSE). Version 1.0 remains available under the [MIT license](LICENSE-MIT-1.0).
