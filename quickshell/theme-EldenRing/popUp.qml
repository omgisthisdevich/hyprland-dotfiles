import QtQuick
import Quickshell
import QtQuick.Layouts

import qs.reusable as Rs
import qs.componentsPopUp as Pu
import qs.themes

ShellRoot {
    PanelWindow {
        id: win
        anchors.top: true
        margins.top: 50
        implicitWidth: 800
        implicitHeight: 500
        exclusionMode: ExclusionMode.Ignore
        color: "transparent"

        readonly property var tabs: ["Media", "Performance", "Notifications"]
        property int current: 0



        Rs.ERFrame{
            anchors.fill: parent
            fill: Theme.background
            padding: Theme.spacing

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
                                font.pixelSize: 10
                                rotation: 45
                                opacity: win.current === tab.index ? 1 : 0
                            }
                        }
                    }
                }            

                // ---- divider ----

                Rs.ERDivider {

                }

                // ---- content ----
                StackLayout {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    currentIndex: win.current

                    Pu.PerformanceTab {
                        anchors.fill: parent
                        anchors.margins: 24
                    }

                    Pu.MediaTab {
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
}

