import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris

import qs.themes
import qs.reusable as Rs

Item {
    id: root

    readonly property var player: Mpris.players.values[0] ?? null
    readonly property real fraction: player && player.length > 0 ? player.position / player.length : 0

    function fmt(s) {
        const m = Math.floor(s / 60)
        const r = Math.floor(s % 60)
        return m + ":" + (r < 10 ? "0" : "") + r
    }

    Timer {
        interval: 1000
        repeat: true
        running: root.player?.isPlaying ?? false
        onTriggered: root.player.positionChanged()
    }

    RowLayout {
        anchors.fill: parent
        spacing: Theme.padding

        Rs.ERFrame{
            Layout.preferredWidth: 120 
            Layout.preferredHeight: 120 
            Image {
                anchors.fill: parent
                source: root.player?.trackArtUrl ?? ""
                fillMode: Image.PreserveAspectCrop
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.spacing

            Rs.ERLabel {
                Layout.fillWidth: true
                text: root.player?.trackTitle || "Nothing playing"
                font.family: Theme.fontHeading
                font.pixelSize: Theme.sizeTitle
                elide: Text.ElideRight
            }

            Rs.ERLabel {
                Layout.fillWidth: true
                text: root.player?.trackArtist || ""
                color: Theme.textMuted
                font.italic: true
                elide: Text.ElideRight
            }

            Item {
                Layout.fillWidth: true
                Layout.preferredHeight: 12

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width
                    height: 2
                    color: Theme.borderInner
                }

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: parent.width * root.fraction
                    height: 2
                    color: Theme.accent
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: mouse => {
                        if (root.player && root.player.canSeek && root.player.positionSupported)
                            root.player.position = mouse.x / width * root.player.length
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true

                Rs.ERLabel {
                    text: root.fmt(root.player?.position ?? 0)
                    color: Theme.textDim
                    font.pixelSize: Theme.sizeSmall
                }
                Item { Layout.fillWidth: true }
                Rs.ERLabel {
                    text: root.fmt(root.player?.length ?? 0)
                    color: Theme.textDim
                    font.pixelSize: Theme.sizeSmall
                }
            }

            RowLayout {
                spacing: 50 // Theme.padding
                Layout.alignment: Qt.AlignHCenter

                Rs.ERLabel {
                    text: "󰼨"
                    color: Theme.accent
                    font.family: Theme.fontIcon
                    font.pixelSize: Theme.sizeIcon
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.player?.previous()
                    }
                }

                Rs.ERLabel {
                    text: root.player?.isPlaying ? "" : ""
                    color: Theme.accentBright
                    font.family: Theme.fontIcon
                    font.pixelSize: Theme.sizeIcon
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.player?.togglePlaying()
                    }
                }

                Rs.ERLabel {
                    text: "󰼧"
                    color: Theme.accent
                    font.family: Theme.fontIcon
                    font.pixelSize: Theme.sizeIcon
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.player?.next()
                    }
                }
            }
        }

        AnimatedImage {
            Layout.preferredWidth: 150
            Layout.preferredHeight: 150
            source: Theme.mascotImg
            fillMode: Image.PreserveAspectFit

        }
    }
}
