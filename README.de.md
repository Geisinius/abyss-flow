<h1 align="center">Abyss Flow</h1>
<p align="center">Für OLED entwickelt · KDE Plasma 6 · Tiefschwarzer Hintergrund · Automatische Vollbildpause</p>

<p align="center">
  <a href="https://github.com/Geisinius/abyss-flow/releases/download/v1.1/abyss-flow-1.1.zip"><strong>Version 1.1 herunterladen (.zip)</strong></a> ·
  <a href="#installation">Installation</a> · <a href="#farbpaletten">Farbpaletten</a> · <a href="README.md">English</a>
</p>

<p align="center"><img src="docs/abyss-flow.gif" width="864" alt="Pinke und cyanfarbene Wellen folgen violetten Konturen auf Schwarz"></p>

Lichtreflexe wandern über fließende Konturen. Plasma berechnet das Muster mit Qt Quick und GLSL in Echtzeit. Wallpaper Engine und Steam werden nicht benötigt.

## Für OLED entwickelt

- **Reines Schwarz (`#000000`).** Zwischen den Linien und ihrem Leuchtrand setzt der Shader Rot, Grün und Blau auf null. Der Hintergrund hat keinen Farbstich.
- **Zufallsgesteuerte Bewegung.** Jeder Bildschirm startet an einer zufälligen Position. Die Konturen wandern, wechseln die Richtung und verformen sich unterschiedlich schnell. Die Lichtspitzen bewegen sich mit. Nur das Vorschau-GIF hat eine feste Schleife.
- **Weniger statische Belastung.** Die Bewegung verteilt helle Bereiche über das Panel. Sie garantiert keine gleichmäßige Pixelalterung und kann Einbrennen nicht ausschließen. Die automatische Pause friert das letzte Bild ein, bei monitorübergreifender Erkennung auch auf dem Zweitmonitor.

Bleibt dein Zweitmonitor beim Spielen sichtbar, deaktiviere dort **Fenster auf allen Monitoren beachten**. So bleibt das Muster auf diesem Bildschirm in Bewegung. Reduziere bei Bedarf die Helligkeit und lass den Bildschirm bei längerer Inaktivität automatisch abschalten.

## Installation

Du brauchst KDE Plasma 6 mit Grafikbeschleunigung und `kpackagetool6`. Öffne im Ordner der heruntergeladenen Release-ZIP ein Terminal. Die Datei bleibt gepackt.

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.1.zip"
```

Wähle per Rechtsklick auf den Desktop **Arbeitsfläche konfigurieren → Hintergrundbildtyp → Abyss Flow**. Falls der Eintrag fehlt, öffne den Dialog erneut oder melde dich einmal ab und wieder an. Die Auswahl gilt pro Bildschirm.

## Farbpaletten

| Abyss · Original | Gletschereis | Polarlicht |
|:---:|:---:|:---:|
| ![Original](docs/original.png) | ![Gletschereis](docs/ice.png) | ![Polarlicht](docs/aurora.png) |
| **Lava** | **Sonnenuntergang** | **Kirschblüte** |
| ![Lava](docs/lava.png) | ![Sonnenuntergang](docs/sunset.png) | ![Kirschblüte](docs/cherry.png) |
| **Amethyst** | **Bernstein** | **Silber** |
| ![Amethyst](docs/amethyst.png) | ![Bernstein](docs/amber.png) | ![Silber](docs/silver.png) |

Für den Look der Vorschau wähle **Sanfte Wellen**, **150 %** Linienbreite, **85 %** Liniendichte und **145 %** Helligkeit.

## Einstellungen

<p align="center"><img src="docs/settings-de.png" width="620" alt="Einstellungen von Abyss Flow mit den Werten der Vorschau"></p>

- **Sanfte Wellen** (Standard) lässt benachbarte Linien versetzt aufleuchten. **Freies Leuchten** verteilt Reflexe über das Muster. **Einzelne Lichtpunkte** verfolgt die Kurven einzelner Linien.
- Neun Farbpaletten oder eigene Farben für Linien, Rand und Kern.
- Geschwindigkeit, Bewegungsradius, Linienbreite, Liniendichte, Helligkeit, Leuchtintensität und Bildrate (5–60 FPS).
- **Automatische Pause** friert die Animation ein, wenn das aktive Fenster auf einem beliebigen Monitor im Vollbild läuft. Beim Wechsel zu einem normalen Fenster läuft sie weiter. Maximierte Fenster und Akkubetrieb sind optional. Deaktiviere „Fenster auf allen Monitoren beachten“, um nur diesen Monitor zu berücksichtigen. Die Einstellungen gelten pro Monitor. Für den Akkubetrieb wird das Plasma-Akkumodul benötigt.

Die Oberfläche ist auf Deutsch und Englisch verfügbar.

## Leistung

Starte mit **30 FPS**. Wenn Plasma ein randloses Spiel als maximiert erkennt, aktiviere zusätzlich **Aktives Fenster maximiert**.

| Zustand | Bilder pro Sekunde | Anteil der GPU-Grafikzeit |
|:---|---:|---:|
| Sanfte Wellen | 30,2 | 0,21 % |
| Pausiert | 0 | <0,01 % |

Einzelmessung mit Qt Quick im Offscreen-Modus bei 2560 × 1440 auf einer Radeon RX 9070 XT mit Standardeinstellungen. Gemessen wurden jeweils fünf Sekunden. Der GPU-Wert entspricht der vom DRM-Treiber gemeldeten Grafikzeit des Testprozesses geteilt durch die Messdauer. Die Desktop-Darstellung durch KWin und die FPS in Spielen wurden dabei nicht gemessen.

## Entfernen

Wechsle zuerst auf allen Bildschirmen zu einem anderen Hintergrundbild.

```sh
kpackagetool6 -t Plasma/Wallpaper -r local.abyssflow
```

## Entwicklung

Zur Installation aus einem Git-Checkout führe `kpackagetool6 -t Plasma/Wallpaper -i "$PWD"` im Hauptordner des Repositorys aus.

Der kompilierte Shader ist enthalten. Nach Änderungen an `contents/ui/adjustable.frag` mit dem Qt-6-Shaderwerkzeug `qsb` neu erzeugen (unter Arch Linux: `/usr/lib/qt6/bin/qsb`):

```sh
qsb --qt6 --qsbversion 64 -o contents/ui/adjustable.frag.qsb contents/ui/adjustable.frag
```

Nach dem Commit die Release-ZIP mit `metadata.json` auf der obersten Ebene erstellen:

```sh
git archive --format=zip -o ../abyss-flow-1.1.zip HEAD metadata.json contents LICENSE LICENSE-MIT-1.0
```

Optische Inspiration: [Iridescence of the Abyss – Steam-Workshop-Vorschau](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). Eigenständige Implementierung ohne mitgelieferte Workshop-Dateien.

## Lizenz

Ab Version 1.1: [GPL-3.0-or-later](LICENSE). Version 1.0 bleibt unter der [MIT-Lizenz](LICENSE-MIT-1.0).
