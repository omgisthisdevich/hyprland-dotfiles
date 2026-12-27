import QtQuick
import QtQuick.Layouts

import qs.themes

RowLayout{
    spacing: 15
        Rectangle {
        color: Theme.borderInner
        Layout.fillWidth: true
        height: 1
    }
    ERLabel{
        text: ""
        rotation: 45
        font.pixelSize: 8
         color: Theme.borderInner
    }
    Rectangle {
        color: Theme.borderInner

        Layout.fillWidth: true
        height: 1
    }
}

