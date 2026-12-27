import QtQuick
import Quickshell

import qs.reusable as Rs

ShellRoot {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: root
            required property var modelData
            screen: modelData
            color: "transparent"

            anchors { top: true; left: true; right: true }
            implicitHeight: 50

            Rs.ERBanner {
                anchors.fill: parent
            }

            PanelLeft {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
            }

            PanelMiddle {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter
            }

            PanelRight{
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter


            }
        }
    }
}
