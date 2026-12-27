import QtQuick
import Quickshell
import QtQuick.Layouts

import qs.reusable as Rs
import qs.themes

Item {
    id: root

    ColumnLayout {
        anchors.fill: parent
        spacing: Theme.spacing

        ColumnLayout {
            Layout.fillWidth: true
            Rs.ERLabel{
                Layout.preferredWidth: 100
                text: "GPU"
            }
            Rectangle {
                Layout.fillWidth: true
                height: 10
                color: Theme.gpu
            }
        }


        ColumnLayout {
            Layout.fillWidth: true
            Rs.ERLabel{
                Layout.preferredWidth: 100
                text: "CPU"
            }
            Rectangle {
                Layout.fillWidth: true
                height: 10
                color: Theme.cpu
            }
        }
        ColumnLayout {
            Layout.fillWidth: true
            Rs.ERLabel{
                Layout.preferredWidth: 100
                text: "RAM"
            }
            Rectangle {
                Layout.fillWidth: true
                height: 10
                color: Theme.ram
            }
        }
        ColumnLayout {
            Layout.fillWidth: true
            Rs.ERLabel{
                Layout.preferredWidth: 100
                text: "DISK"
            }
            Rectangle {
                Layout.fillWidth: true
                height: 10
                color: Theme.disk
            }
        }


    }
}
