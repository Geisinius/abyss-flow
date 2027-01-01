import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kquickcontrols as KQC

Kirigami.FormLayout {
    id: root
    readonly property bool de: (Qt.locale().uiLanguages[0] || Qt.locale().name).startsWith("de")
    property var configDialog
    property var wallpaperConfiguration
    twinFormLayouts: parentLayout
    property alias formLayout: root
    property alias cfg_GlowMode: mode.currentIndex
    property alias cfg_Speed: speed.value
    property alias cfg_Radius: radius.value
    property alias cfg_Thickness: thickness.value
    property alias cfg_Density: density.value
    property alias cfg_Brightness: brightness.value
    property alias cfg_Glow: glow.value
    property alias cfg_Fps: fps.value
    property alias cfg_PauseFullscreen: fullscreen.checked
    property alias cfg_PauseMaximized: maximized.checked
    property alias cfg_PauseAllScreens: allScreens.checked
    property alias cfg_PauseBattery: battery.checked
    property alias cfg_BaseTint: base.color
    property alias cfg_AccentA: first.color
    property alias cfg_AccentB: second.color
    readonly property var presets: [
        ["Abyss · Original", "#1d0c38", "#db03ff", "#05d9ff"],
        [de ? "Gletschereis" : "Glacier Ice", "#071d38", "#087aff", "#b9ffff"],
        [de ? "Polarlicht" : "Northern Lights", "#052d28", "#00e688", "#94faff"],
        ["Lava", "#360906", "#ff3409", "#ffda53"],
        [de ? "Sonnenuntergang" : "Sunset", "#300e2c", "#ff2977", "#ffad45"],
        [de ? "Kirschblüte" : "Cherry Blossom", "#320e22", "#ff499b", "#ffe4ee"],
        ["Amethyst", "#1c0937", "#843cff", "#edbcff"],
        [de ? "Bernstein" : "Amber", "#291905", "#ff9400", "#fff4a8"],
        [de ? "Silber" : "Silver", "#181818", "#929292", "#ffffff"]
    ]
    function applyPreset(index) {
        const preset = presets[index]
        base.color = preset[1]
        first.color = preset[2]
        second.color = preset[3]
    }

    component Setting: RowLayout {
        property alias value: slider.value
        property alias low: slider.from
        property alias high: slider.to
        property alias step: slider.stepSize
        property string suffix: " %"
        QQC.Slider {
            id: slider
            from: 10
            to: 250
            stepSize: 5
            snapMode: QQC.Slider.SnapAlways
            Layout.preferredWidth: 220
        }
        QQC.Label {
            Layout.minimumWidth: 68
            text: Math.round(slider.value) + parent.suffix
        }
    }
    QQC.ComboBox {
        id: mode
        Kirigami.FormData.label: root.de ? "Glow-Bewegung:" : "Glow motion:"
        model: root.de ? ["Freies Leuchten", "Sanfte Wellen", "Einzelne Lichtpunkte"]
                       : ["Free Glow", "Gentle Waves", "Individual Sparks"]
        Layout.preferredWidth: 288
    }
    Setting { id: speed; Kirigami.FormData.label: root.de ? "Geschwindigkeit:" : "Speed:" }
    Setting { id: radius; Kirigami.FormData.label: root.de ? "Bewegungsradius:" : "Motion radius:"; low: 0; high: 35; step: 1 }
    Setting { id: thickness; Kirigami.FormData.label: root.de ? "Linienbreite:" : "Line width:"; low: 25 }
    Setting { id: density; Kirigami.FormData.label: root.de ? "Liniendichte:" : "Line density:"; low: 25; high: 200 }
    Setting { id: brightness; Kirigami.FormData.label: root.de ? "Helligkeit:" : "Brightness:" }
    Setting { id: glow; Kirigami.FormData.label: root.de ? "Leuchtintensität:" : "Glow intensity:"; low: 0 }
    Setting { id: fps; Kirigami.FormData.label: root.de ? "Bildrate:" : "Frame rate:"; low: 5; high: 60; suffix: " FPS" }
    QQC.ComboBox {
        Kirigami.FormData.label: root.de ? "Farbpalette:" : "Color palette:"
        Layout.preferredWidth: 288
        model: root.presets.map(p => p[0])
        currentIndex: root.presets.findIndex(p => Qt.colorEqual(base.color,p[1])
            && Qt.colorEqual(first.color,p[2]) && Qt.colorEqual(second.color,p[3]))
        displayText: currentIndex < 0 ? (root.de ? "Benutzerdefiniert" : "Custom") : currentText
        onActivated: index => root.applyPreset(index)
    }
    RowLayout {
        Kirigami.FormData.label: root.de ? "Linien / Rand / Kern:" : "Lines / rim / core:"
        KQC.ColorButton { id: base; dialogTitle: root.de ? "Linienfarbe" : "Line color" }
        KQC.ColorButton { id: first; dialogTitle: root.de ? "Glow-Rand" : "Glow rim" }
        KQC.ColorButton { id: second; dialogTitle: root.de ? "Glow-Kern" : "Glow core" }
    }
    ColumnLayout {
        Kirigami.FormData.label: root.de ? "Automatische Pause:" : "Auto-pause:"
        spacing: 0
        QQC.CheckBox { id: fullscreen; text: root.de ? "Aktives Fenster im Vollbild" : "Active window is fullscreen" }
        QQC.CheckBox { id: maximized; text: root.de ? "Aktives Fenster maximiert" : "Active window is maximized" }
        QQC.CheckBox {
            id: allScreens
            enabled: fullscreen.checked || maximized.checked
            text: root.de ? "Fenster auf allen Monitoren beachten" : "Watch windows on all screens"
        }
        QQC.CheckBox { id: battery; text: root.de ? "Im Akkubetrieb" : "On battery power" }
    }
    QQC.Button {
        text: root.de ? "Standardwerte wiederherstellen" : "Restore defaults"
        onClicked: {
            mode.currentIndex = 1
            fullscreen.checked = allScreens.checked = true
            maximized.checked = battery.checked = false
            speed.value = density.value = 60
            radius.value = 10
            thickness.value = brightness.value = glow.value = 100
            fps.value = 30
            root.applyPreset(0)
        }
    }
}
