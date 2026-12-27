import QtQuick
import Quickshell.Hyprland
import Quickshell.Wayland

import qs
import qs.reusable as Rs

Row {
    spacing: 16

    // workspace
    Row {
        spacing: 6

        Repeater {
            model: Hyprland.workspaces

            Rs.ERGlowButton {
                required property var modelData
                readonly property int workspaceId: modelData.id

                anchors.verticalCenter: parent.verticalCenter
                visible: workspaceId > 0
                width: active ? 40 : 30
                height: 30
                text: workspaceId
                active: Hyprland.focusedWorkspace?.id === workspaceId
                onClicked: modelData.activate()

                Behavior on width {
                    NumberAnimation { duration: 300; easing.type: Easing.OutCubic }
                }
            }
        }
    }

   
    // focused window
    Row {
        id: focused
        readonly property var win: ToplevelManager.activeToplevel

        anchors.verticalCenter: parent.verticalCenter
        visible: win !== null
        spacing: 8

        Text {
            text: focused.win?.appId ?? ""
            color: Theme.accentBright
            font.family: Theme.fontHeading
            font.pixelSize: Theme.sizeTab
            font.capitalization: Font.AllUppercase
        }

        Text {
            width: Math.min(implicitWidth, 260)
            elide: Text.ElideRight
            text: focused.win?.title ?? ""
            color: Theme.textDim
            font.family: Theme.fontHeading
            font.pixelSize: Theme.sizeTab
            font.italic: true
        }
    }
}
