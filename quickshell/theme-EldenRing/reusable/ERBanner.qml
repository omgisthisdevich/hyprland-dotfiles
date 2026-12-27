import QtQuick

Item {
    id: banner

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "#001e1b12" }
            GradientStop { position: 0.18; color: "#b31e1b12" }
            GradientStop { position: 0.38; color: "#ff0d0c07" }
            GradientStop { position: 0.62; color: "#ff0d0c07" }
            GradientStop { position: 0.82; color: "#b31e1b12" }
            GradientStop { position: 1.0; color: "#001e1b12" }
        }
    }

    Repeater {
        model: 2

        Rectangle {
            required property int index
            y: index * (banner.height - 1)
            width: banner.width
            height: 1
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: "#00aa9e78" }
                GradientStop { position: 0.18; color: "#99aa9e78" }
                GradientStop { position: 0.82; color: "#99aa9e78" }
                GradientStop { position: 1.0; color: "#00aa9e78" }
            }
        }
    }
}
