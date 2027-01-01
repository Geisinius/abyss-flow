<h1 align="center">Abyss Flow</h1>
<p align="center">Für OLED entwickelt · KDE Plasma 6 · Tiefschwarzer Hintergrund · Automatische Vollbildpause</p>

<p align="center">
  <a href="https://github.com/Geisinius/abyss-flow/releases/download/v1.3/abyss-flow-1.3.zip"><strong>Version 1.3 herunterladen (.zip)</strong></a> ·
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
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.3.zip"
```

Wähle per Rechtsklick auf den Desktop **Arbeitsfläche konfigurieren → Hintergrundbildtyp → Abyss Flow**. Falls der Eintrag fehlt, öffne den Dialog erneut oder melde dich einmal ab und wieder an. Die Auswahl gilt pro Bildschirm.

**Update:** Bei bestehender Installation verwende `-u` statt `-i`. Melde dich anschließend ab und wieder an, falls Plasma noch die vorherige Fassung anzeigt.

## Farbpaletten

| Abyss · Original | Gletschereis | Polarlicht |
|:---:|:---:|:---:|
| ![Original](docs/original.png) | ![Gletschereis](docs/ice.png) | ![Polarlicht](docs/aurora.png) |
| **Lava** | **Sonnenuntergang** | **Kirschblüte** |
| ![Lava](docs/lava.png) | ![Sonnenuntergang](docs/sunset.png) | ![Kirschblüte](docs/cherry.png) |
| **Amethyst** | **Bernstein** | **Silber** |
| ![Amethyst](docs/amethyst.png) | ![Bernstein](docs/amber.png) | ![Silber](docs/silver.png) |

**Standard ab 1.2:** Sanfte Wellen, **60 % Geschwindigkeit**, **10 % Bewegungsradius**, **60 % Liniendichte** und 30 FPS. Gespeicherte Einzelwerte haben Vorrang. „Standardwerte wiederherstellen“ setzt alle Optionen des aktuellen Bildschirms zurück.

Die Vorschau zeigt eine hellere Variante mit 100 % Geschwindigkeit, 13 % Bewegungsradius, 150 % Linienbreite, 85 % Liniendichte und 145 % Helligkeit.

## Einstellungen

<p align="center"><img src="docs/settings-de.png" width="620" alt="Einstellungen von Abyss Flow mit den Werten der Vorschau"></p>

- **Sanfte Wellen** (Standard) lässt benachbarte Linien versetzt aufleuchten. **Freies Leuchten** verteilt Reflexe über das Muster. **Einzelne Lichtpunkte** verfolgt die Kurven einzelner Linien.
- Neun Farbpaletten oder eigene Farben für Linien, Rand und Kern.
- Geschwindigkeit, Bewegungsradius, Linienbreite, Liniendichte, Helligkeit, Leuchtintensität und Bildrate (5–60 FPS).
- **Automatische Pause** friert die Animation ein, wenn das aktive Fenster auf einem beliebigen Monitor im Vollbild läuft. Beim Wechsel zu einem normalen Fenster läuft sie weiter. Maximierte Fenster und Akkubetrieb sind optional. Deaktiviere „Fenster auf allen Monitoren beachten“, um nur diesen Monitor zu berücksichtigen. Die Einstellungen gelten pro Monitor. Für den Akkubetrieb wird das Plasma-Akkumodul benötigt.

Die Oberfläche ist auf Deutsch und Englisch verfügbar.

## Leistung

Starte mit **30 FPS**. Wenn Plasma ein randloses Spiel als maximiert erkennt, aktiviere zusätzlich **Aktives Fenster maximiert**.

Seit Version 1.2 berechnet der Shader nur den sichtbaren Bildausschnitt und überspringt die Lichtberechnung außerhalb des Leuchtrands. Für einzelne Lichtpunkte berechnet die CPU die Kurvenrichtung direkt aus den Wellenfunktionen. Auflösung und FPS-Limit bleiben dabei unverändert.

**GPU-Zeit pro Bild** für den Shader bei gleichen Einstellungen (60/10/60) auf einer Radeon RX 9070 XT, 2560 × 1440:

| Modus | 1.1 | 1.2 |
|:---|---:|---:|
| Sanfte Wellen | 52,3 µs | 29,1 µs |
| Freies Leuchten | 37,8 µs | 22,7 µs |
| Einzelne Lichtpunkte | 39,8 µs | 28,7 µs |

Isolierter OpenGL-Test mit wechselnder Reihenfolge: Median aus 200 Messungen mit je 12 Zeichenaufrufen nach 20 Aufwärmrunden. Die Werte hängen von Hardware und Auslastung ab. Sie erfassen weder die gesamte Desktop-Last noch den Stromverbrauch.

Version 1.3 übergibt die Bewegung als vier einzelne Zahlen von QML an den Shader. Das spart die Konstruktion zweier Vektoren pro Bild. In einem separaten Qt-Test mit „Sanfte Wellen“ bei 2560 × 1440 und 30 FPS sank die CPU-Zeit pro Bild von 114 auf 107 µs (Median aus je acht Messungen à vier Sekunden). Die neun getesteten Bildpaare hatten identische RGB-Werte. Eine Stromersparnis ist nicht nachgewiesen.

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
git archive --format=zip -o ../abyss-flow-1.3.zip HEAD metadata.json contents LICENSE LICENSE-MIT-1.0
```

Optische Inspiration: [Iridescence of the Abyss – Steam-Workshop-Vorschau](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). Eigenständige Implementierung ohne mitgelieferte Workshop-Dateien.

## Lizenz

Ab Version 1.1: [GPL-3.0-or-later](LICENSE). Version 1.0 bleibt unter der [MIT-Lizenz](LICENSE-MIT-1.0).
