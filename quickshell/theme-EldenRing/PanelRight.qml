import QtQuick
import Quickshell
import Quickshell.Bluetooth
import Quickshell.Networking
import Quickshell.Services.Pipewire
import Quickshell.Services.UPower
import qs
import qs.reusable as Rs

Row {
    id: root

    readonly property var adapter: Bluetooth.defaultAdapter
    readonly property var sink: Pipewire.defaultAudioSink
    readonly property var battery: UPower.displayDevice

    PwObjectTracker {
        objects: [root.sink]
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Rs.ERButton {
        anchors.verticalCenter: parent.verticalCenter
        text: Networking.wifiEnabled ? "󰤥" : "Wi-Fi off"
        onClicked: Networking.wifiEnabled = !Networking.wifiEnabled
    }

    Rs.ERButton {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.adapter !== null
        text: root.adapter?.enabled ? "" : "BT off"
        onClicked: root.adapter.enabled = !root.adapter.enabled
    }

    Rs.ERButton {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.sink?.audio != null
        text: root.sink?.audio?.muted ? " " : " " + Math.round((root.sink?.audio?.volume ?? 0) * 100) + "%"
        onClicked: root.sink.audio.muted = !root.sink.audio.muted
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.battery?.isLaptopBattery ?? false
        text: "  " + Math.round((root.battery?.percentage ?? 0) * 100) + "%"
        color: Theme.textDim
        font.family: Theme.fontHeading
        font.pixelSize: Theme.sizeTab
    }

    Rectangle {
        anchors.verticalCenter: parent.verticalCenter
        width: 1
        height: 18
        color: Theme.borderOuter
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        text: Qt.formatDateTime(clock.date, "ddd, d MMM   HH:mm")
        color: Theme.accentBright
        font.family: Theme.fontHeading
        font.pixelSize: Theme.sizeTab
    }
}
