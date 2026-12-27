import QtQuick
import Quickshell
import QtQuick.Layouts
import qs.reusable as Rs

ShellRoot {
    PanelWindow {
        id: win
        anchors.top: true
        margins.top: 50
        implicitWidth: 800
        implicitHeight: 500
        exclusionMode: ExclusionMode.Ignore

        readonly property var tabs: ["Media", "Performance", "Notifications"]
        property int current: 0

        color: Theme.background
        
        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 12
            spacing: 8

            // ---- tabs ----
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 4
                uniformCellSizes: true

                Repeater {
                    model: win.tabs

                    Column {
                        id: tab
                        required property string modelData
                        required property int index
                        Layout.fillWidth: true
                        spacing: 2

                        Rs.ERButton {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: tab.modelData
                            active: win.current === tab.index
                            onClicked: win.current = tab.index
                        }

                        Rs.ERLabel {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "󰝤"
                            rotation: 45
                            opacity: win.current === tab.index ? 1 : 0
                        }
                    }
                }
            }            

            // ---- divider ----
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1
                color: "black"
            }

            // ---- content ----
            StackLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: win.current



                MediaTab {
                    anchors.fill: parent
                    anchors.margins: 24
                }


                Item { Text { anchors.centerIn: parent; text: "Performance";  }}
                Item { 
                    Text { anchors.centerIn: parent; text: "Notifications";  } 
                }

            }
        }
    }
}

