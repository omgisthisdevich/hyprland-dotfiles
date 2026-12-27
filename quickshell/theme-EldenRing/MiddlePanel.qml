import QtQuick
import Quickshell

import qs
import qs.reusable as Rs

Row {
    id: middle
    spacing: 14

    component Divider: Item {
        id: divider
        property bool flipped: false

        implicitWidth: 100
        implicitHeight: 8
        anchors.verticalCenter: parent.verticalCenter
        rotation: flipped ? 180 : 0

        Rectangle {
            width: 90
            height: 1
            anchors.verticalCenter: parent.verticalCenter
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "transparent" }
                GradientStop { position: 1.0; color: Theme.accentDim }
            }
        }

        Rectangle {
            x: 93
            width: 5
            height: 5
            anchors.verticalCenter: parent.verticalCenter
            rotation: 45
            color: "transparent"
            border.width: 1
            border.color: Theme.accentDim
        }
    }

    Divider {}

    Rs.ERButton {
        anchors.verticalCenter: parent.verticalCenter
        text: "󰣇"
        textSize: 30
        onClicked: Quickshell.execDetached([
            "sh", "-c",
            `qs kill -p "$1" || qs -p "$1"`, "sh",
            Quickshell.shellPath("popUp.qml")
        ])   

    }

    Divider { flipped: true }
}
