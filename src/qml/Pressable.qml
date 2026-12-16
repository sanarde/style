import QtQuick

Item {
    id: root

    property color color: "transparent"
    property color hoverColor: Qt.alpha(Theme.onSurface, Tokens.hoverOpacity)
    property string label
    property real radius: height / 2
    property real topLeftRadius: radius
    property real topRightRadius: radius
    property real bottomLeftRadius: radius
    property real bottomRightRadius: radius
    property real pressedRadius: 12
    property real pressedScale: 0.95
    readonly property bool pressed: tap.pressed
    readonly property bool hovered: hover.hovered

    signal clicked

    opacity: enabled ? 1 : 0.5
    scale: pressed ? pressedScale : 1

    Behavior on scale {
        SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.001 }
    }

    Accessible.role: Accessible.Button
    Accessible.name: label
    Accessible.onPressAction: root.clicked()

    Rectangle {
        id: shape
        anchors.fill: parent
        color: root.color
        topLeftRadius: root.pressed ? root.pressedRadius : root.topLeftRadius
        topRightRadius: root.pressed ? root.pressedRadius : root.topRightRadius
        bottomLeftRadius: root.pressed ? root.pressedRadius : root.bottomLeftRadius
        bottomRightRadius: root.pressed ? root.pressedRadius : root.bottomRightRadius

        Behavior on color {
            ColorAnimation { duration: 150 }
        }
        Behavior on topLeftRadius {
            SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.25 }
        }
        Behavior on topRightRadius {
            SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.25 }
        }
        Behavior on bottomLeftRadius {
            SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.25 }
        }
        Behavior on bottomRightRadius {
            SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.25 }
        }

        Rectangle {
            anchors.fill: parent
            color: root.hoverColor
            visible: root.hovered
            topLeftRadius: shape.topLeftRadius
            topRightRadius: shape.topRightRadius
            bottomLeftRadius: shape.bottomLeftRadius
            bottomRightRadius: shape.bottomRightRadius
        }
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }

    TapHandler {
        id: tap
        onTapped: root.clicked()
    }
}
