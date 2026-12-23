import QtQuick
import org.kde.taskmanager as Tasks

Item {
    id: monitor
    property bool fullscreen: true
    property bool maximized: false
    property bool allScreens: true
    property bool battery: false
    readonly property bool paused: blocked || (power.item?.onBattery ?? false)
    property bool blocked: false

    Loader {
        id: power
        active: monitor.battery
        source: "BatteryStatus.qml"
    }

    Tasks.VirtualDesktopInfo { id: desktops }
    Tasks.ActivityInfo { id: activities }
    Tasks.TasksModel {
        id: tasks
        groupMode: Tasks.TasksModel.GroupDisabled
        filterMinimized: true
        filterByVirtualDesktop: true
        virtualDesktop: desktops.currentDesktop
        filterByActivity: true
        activity: activities.currentActivity
        filterByScreen: !monitor.allScreens
        screenGeometry: Qt.rect(monitor.Screen.virtualX, monitor.Screen.virtualY,
                                monitor.Screen.width, monitor.Screen.height)
    }
    function updatePause() {
        for (let i=0; i<windows.count; ++i) {
            if (windows.objectAt(i)?.blocks) {
                blocked = true
                return
            }
        }
        blocked = false
    }
    Instantiator {
        id: windows
        active: monitor.fullscreen || monitor.maximized
        model: tasks
        delegate: QtObject {
            required property var model
            readonly property bool blocks: !!model.IsWindow && model.IsActive && !model.IsMinimized &&
                ((monitor.fullscreen && model.IsFullScreen) ||
                 (monitor.maximized && model.IsMaximized))
            onBlocksChanged: Qt.callLater(monitor.updatePause)
        }
        onObjectAdded: Qt.callLater(monitor.updatePause)
        onObjectRemoved: Qt.callLater(monitor.updatePause)
        onCountChanged: Qt.callLater(monitor.updatePause)
    }
}
