import QtQuick
import qs.themes

Item {
    id: root

    default property alias content: holder.data
    property bool doubleBorder: true
    property int padding: 0
    property color fill: "transparent"

    readonly property int inset: doubleBorder
        ? Theme.borderWidth * 2 + Theme.frameGap + padding
        : Theme.borderWidth + padding

    Rectangle {
        anchors.fill: parent
        color: root.fill
        radius: Theme.radius
        border.width: Theme.borderWidth
        border.color: Theme.borderOuter
    }

    Rectangle {
        visible: root.doubleBorder
        anchors.fill: parent
        anchors.margins: Theme.borderWidth + Theme.frameGap
        color: "transparent"
        radius: Math.max(0, Theme.radius - 1)
        border.width: Theme.borderWidth
        border.color: Theme.borderInner
    }

    Item {
        id: holder
        anchors.fill: parent
        anchors.margins: root.inset
    }
}
