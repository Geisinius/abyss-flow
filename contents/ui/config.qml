import QtQuick
import QtQuick.Controls as QQC
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kquickcontrols as KQC

Kirigami.FormLayout {
    id: root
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
    property alias cfg_BaseTint: base.color
    property alias cfg_AccentA: first.color
    property alias cfg_AccentB: second.color
    readonly property var presets: [
        ["Abyss · Original", "#1d0c38", "#db03ff", "#05d9ff"],
        ["Gletschereis", "#071d38", "#087aff", "#b9ffff"],
        ["Polarlicht", "#052d28", "#00e688", "#94faff"],
        ["Lava", "#360906", "#ff3409", "#ffda53"],
        ["Sonnenuntergang", "#300e2c", "#ff2977", "#ffad45"],
        ["Kirschblüte", "#320e22", "#ff499b", "#ffe4ee"],
        ["Amethyst", "#1c0937", "#843cff", "#edbcff"],
        ["Bernstein", "#291905", "#ff9400", "#fff4a8"],
        ["Silber", "#181818", "#929292", "#ffffff"]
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
        Kirigami.FormData.label: "Glow-Bewegung:"
        model: ["Freies Leuchten", "Sanfte Wellen", "Einzelne Lichtpunkte"]
        Layout.preferredWidth: 288
    }
    Setting { id: speed; Kirigami.FormData.label: "Geschwindigkeit:" }
    Setting { id: radius; Kirigami.FormData.label: "Bewegungsradius:"; low: 0; high: 35; step: 1 }
    Setting { id: thickness; Kirigami.FormData.label: "Linienbreite:"; low: 25 }
    Setting { id: density; Kirigami.FormData.label: "Liniendichte:"; low: 25; high: 200 }
    Setting { id: brightness; Kirigami.FormData.label: "Helligkeit:" }
    Setting { id: glow; Kirigami.FormData.label: "Leuchtintensität:"; low: 0 }
    Setting { id: fps; Kirigami.FormData.label: "Bildrate:"; low: 5; high: 60; suffix: " FPS" }
    QQC.ComboBox {
        Kirigami.FormData.label: "Farbpalette:"
        Layout.preferredWidth: 288
        model: root.presets.map(p => p[0])
        currentIndex: root.presets.findIndex(p => Qt.colorEqual(base.color,p[1])
            && Qt.colorEqual(first.color,p[2]) && Qt.colorEqual(second.color,p[3]))
        displayText: currentIndex < 0 ? "Benutzerdefiniert" : currentText
        onActivated: index => root.applyPreset(index)
    }
    RowLayout {
        Kirigami.FormData.label: "Linien / Rand / Kern:"
        KQC.ColorButton { id: base; dialogTitle: "Linienfarbe" }
        KQC.ColorButton { id: first; dialogTitle: "Glow-Rand" }
        KQC.ColorButton { id: second; dialogTitle: "Glow-Kern" }
    }
    QQC.Button {
        text: "Standardwerte wiederherstellen"
        onClicked: {
            mode.currentIndex = 1
            speed.value = thickness.value = density.value = brightness.value = glow.value = 100
            radius.value = 13
            fps.value = 30
            root.applyPreset(0)
        }
    }
}
