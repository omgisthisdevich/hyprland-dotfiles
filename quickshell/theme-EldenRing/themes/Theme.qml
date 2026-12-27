pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    FileView {
        path: Quickshell.shellPath("config.json")
        blockLoading: true
        watchChanges: true
        onFileChanged: reload()

        JsonAdapter {
            id: config

            property string theme: "gold"
            property string mascotImg: ""      


            property JsonObject fonts: JsonObject {
                property string heading: "EB Garamond"
                property string body: "EB Garamond"
                property string icon: "Symbols Nerd Font Mono"
                property real headingSpacing: 1.5
                property bool headingCaps: true
            }
            property JsonObject sizes: JsonObject {
                property int caption: 14
                property int small: 16
                property int body: 18
                property int tab: 17
                property int title: 26
                property int icon: 28
            }
            property JsonObject shape: JsonObject {
                property int radius: 3
                property int borderWidth: 1
                property int frameGap: 5
                property int padding: 24
                property int spacing: 12
            }
        }
    }

    FileView {
        path: Quickshell.shellPath("themes/" + config.theme + ".json")
        blockLoading: true
        watchChanges: true
        onFileChanged: reload()

        JsonAdapter {
            id: t

            property JsonObject colors: JsonObject {
                property string accent: "#c9a95c"
                property string accentBright: ""
                property string accentDim: ""
                property string textOnAccent: "#0f0c09"
                property string background: "#0f0c09"
                property string surface: "#1c1610"
                property string borderOuter: "#6b5a33"
                property string borderInner: "#3a3022"
                property string text: "#efe2b8"
                property string textMuted: "#a8976b"
                property string textDim: "#8a7a55"
                property string gpu: "#a63a32"
                property string cpu: "#a6aaaa"
                property string ram: "#3f6aa8"
                property string disk: "#5f8a3a"
                property string danger: "#d85a30"

            }
        }
    }

    readonly property color accent: t.colors.accent
    readonly property color accentBright: t.colors.accentBright !== "" ? t.colors.accentBright : Qt.lighter(accent, 1.25)
    readonly property color accentDim: t.colors.accentDim !== "" ? t.colors.accentDim : Qt.darker(accent, 1.8)
    readonly property color textOnAccent: t.colors.textOnAccent
    readonly property color background: t.colors.background
    readonly property color surface: t.colors.surface
    readonly property color borderOuter: t.colors.borderOuter
    readonly property color borderInner: t.colors.borderInner
    readonly property color text: t.colors.text
    readonly property color textMuted: t.colors.textMuted
    readonly property color textDim: t.colors.textDim
    readonly property color gpu: t.colors.gpu
    readonly property color cpu: t.colors.cpu
    readonly property color ram: t.colors.ram
    readonly property color disk: t.colors.disk
    readonly property color danger: t.colors.danger

    readonly property string fontHeading: config.fonts.heading
    readonly property string fontBody: config.fonts.body
    readonly property string fontIcon: config.fonts.icon
    readonly property real headingSpacing: config.fonts.headingSpacing
    readonly property bool headingCaps: config.fonts.headingCaps

    readonly property int sizeCaption: config.sizes.caption
    readonly property int sizeSmall: config.sizes.small
    readonly property int sizeBody: config.sizes.body
    readonly property int sizeTab: config.sizes.tab
    readonly property int sizeTitle: config.sizes.title
    readonly property int sizeIcon: config.sizes.icon

    readonly property int radius: config.shape.radius
    readonly property int borderWidth: config.shape.borderWidth
    readonly property int frameGap: config.shape.frameGap
    readonly property int padding: config.shape.padding
    readonly property int spacing: config.shape.spacing

        readonly property string mascotImg: config.mascotImg !== "" ? "file://" + Quickshell.shellPath(config.mascotImg) : ""
}
