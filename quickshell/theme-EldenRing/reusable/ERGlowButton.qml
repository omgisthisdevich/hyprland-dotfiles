import QtQuick
import QtQuick.Effects
import qs.themes

ERButton {
    id: glowButton

    property bool hasGlow: true
    readonly property bool lit: hasGlow && hovered && !active

    RectangularShadow {
        z: -1
        anchors.fill: parent
        radius: Theme.radius
        blur: 11
        spread: 1
        color: Qt.alpha(Theme.accentBright, 0.45)
        opacity: glowButton.lit ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 150 } }
    }

    Rectangle {
        z: -1
        anchors.fill: parent
        radius: Theme.radius
        color: glowButton.active ? Qt.tint("#14130f", Qt.alpha(Theme.accent, 0.3)) : "#14130f"
        border.width: Theme.borderWidth
        border.color: glowButton.active ? Theme.accentBright : glowButton.lit ? Qt.alpha(Theme.accentBright, 0.7) : Theme.borderOuter

        Repeater {
            model: 5
            Rectangle {
                required property int index
                anchors.fill: parent
                anchors.margins: index + 1
                radius: Math.max(0, Theme.radius - index - 1)
                color: "transparent"
                border.color: Theme.accentBright
                opacity: glowButton.active || glowButton.lit ? 0.24 - index * 0.045 : 0
                Behavior on opacity { NumberAnimation { duration: 150 } }
            }
        }
    }
}
