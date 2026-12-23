# Abyss Flow

[Abyss Flow 1.0 herunterladen (.zip)](https://github.com/Geisinius/abyss-flow/releases/download/v1.0/abyss-flow-1.0.zip) · [English](README.md)

Ein animiertes Hintergrundbild für KDE Plasma 6. Auf schwarzem Grund bewegen sich farbige Lichtreflexe über fließende Konturen. Das Muster entsteht in Echtzeit mit Qt Quick und einem GLSL-Shader. Wallpaper Engine und Steam werden nicht benötigt.

## Installation

Du brauchst KDE Plasma 6 mit Grafikbeschleunigung und `kpackagetool6`. Öffne im Ordner der heruntergeladenen Release-ZIP ein Terminal. Die Datei bleibt gepackt.

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD/abyss-flow-1.0.zip"
```

Alternativ direkt im geklonten Git-Repository:

```sh
kpackagetool6 -t Plasma/Wallpaper -i "$PWD"
```

Wähle per Rechtsklick auf den Desktop **Arbeitsfläche konfigurieren → Hintergrundbildtyp → Abyss Flow**. Falls der Eintrag fehlt, öffne den Dialog erneut oder melde dich einmal ab und wieder an. Die Auswahl gilt pro Bildschirm.

## Einstellungen

- **Sanfte Wellen** (Standard) lässt benachbarte Linien versetzt aufleuchten. **Freies Leuchten** verteilt Reflexe über das Muster. **Einzelne Lichtpunkte** verfolgt die Kurven einzelner Linien.
- Neun Farbpaletten oder eigene Farben für Linien, Rand und Kern.
- Geschwindigkeit, Bewegungsradius, Linienbreite, Liniendichte, Helligkeit, Leuchtintensität und Bildrate (5–60 FPS).
- **Automatische Pause** friert die Animation ein, wenn das aktive Fenster auf einem beliebigen Monitor im Vollbild läuft. Beim Wechsel zu einem normalen Fenster läuft sie weiter. Maximierte Fenster und Akkubetrieb sind optional. Deaktiviere „Fenster auf allen Monitoren beachten“, um nur diesen Monitor zu berücksichtigen. Die Einstellungen gelten pro Monitor. Für den Akkubetrieb wird das Plasma-Akkumodul benötigt.

Das Muster verändert sich zufallsgesteuert. Freie Flächen sind im Shader schwarz (`#000000`). Das garantiert keinen Schutz vor OLED-Burn-in.

## Entfernen

Wechsle zuerst auf allen Bildschirmen zu einem anderen Hintergrundbild.

```sh
kpackagetool6 -t Plasma/Wallpaper -r local.abyssflow
```

## Entwicklung

Der kompilierte Shader ist enthalten. Nach Änderungen an `contents/ui/adjustable.frag` mit dem Qt-6-Shaderwerkzeug `qsb` neu erzeugen (unter Arch Linux: `/usr/lib/qt6/bin/qsb`):

```sh
qsb --qt6 --qsbversion 64 -o contents/ui/adjustable.frag.qsb contents/ui/adjustable.frag
```

Nach dem Commit die Release-ZIP mit `metadata.json` auf der obersten Ebene erstellen:

```sh
git archive --format=zip -o ../abyss-flow-1.0.zip HEAD metadata.json contents LICENSE
```

Optische Inspiration: [Iridescence of the Abyss – Steam-Workshop-Vorschau](https://steamcommunity.com/sharedfiles/filedetails/?id=3526975255). Eigenständige Implementierung ohne mitgelieferte Workshop-Dateien.
