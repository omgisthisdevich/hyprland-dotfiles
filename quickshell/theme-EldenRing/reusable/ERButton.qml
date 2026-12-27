import QtQuick
import qs.themes

Item {
    id: root

    Component.onCompleted: console.log("sizeTab =", Theme.sizeTab)

    property string text: ""
    property bool active: false
    property bool hasFrame: false
    property int horizontalPadding: 16
    property int verticalPadding: 8
    property int textSize: 0
    readonly property bool hovered: mouse.containsMouse

    signal clicked()

    implicitWidth: label.implicitWidth + horizontalPadding * 2
    implicitHeight: label.implicitHeight + verticalPadding * 2

    Rectangle {
        anchors.fill: parent
        visible: root.hasFrame
        color: "transparent"
        radius: Theme.radius
        border.width: Theme.borderWidth
        border.color: root.active ? Theme.accent : root.hovered ? Theme.accentDim : Theme.borderOuter
    }

    Text {
        id: label
        anchors.centerIn: parent
        text: root.text
        color: root.active ? Theme.accentBright : root.hovered ? Theme.accent : Theme.textDim
        font.family: Theme.fontHeading
        font.pixelSize: root.textSize > 0 ? root.textSize : Theme.sizeTab 
        font.capitalization: Theme.headingCaps ? Font.AllUppercase : Font.MixedCase
        font.letterSpacing: Theme.headingSpacing
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
