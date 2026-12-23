import QtQuick
import org.kde.plasma.private.battery as Power

Item {
    readonly property bool onBattery: battery.hasInternalBatteries && !battery.pluggedIn
    Power.BatteryControlModel { id: battery }
}
