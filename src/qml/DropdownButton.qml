// SPDX-License-Identifier: GPL-3.0-only

import QtQuick

Rectangle {
    id: button

    property alias text: label.text
    property bool expanded: false

    signal clicked

    implicitWidth: label.implicitWidth + arrow.width + 24
    implicitHeight: 40
    radius: Tokens.cornerSmall
    color: "transparent"
    border.width: 1
    border.color: expanded ? Theme.primary : Theme.outline
    activeFocusOnTab: true

    Accessible.role: Accessible.ComboBox
    Accessible.name: label.text
    Accessible.onPressAction: button.clicked()

    StateLayer {
        anchors.fill: parent
        radius: parent.radius
        hovered: hover.hovered
        pressed: tap.pressed
        focused: button.activeFocus
    }

    Text {
        id: label

        anchors.left: parent.left
        anchors.leftMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        font.pixelSize: Tokens.labelLarge
        font.weight: Font.Medium
        color: Theme.onSurfaceVariant
    }

    Icon {
        id: arrow

        anchors.right: parent.right
        anchors.rightMargin: 4
        anchors.verticalCenter: parent.verticalCenter
        name: "arrow_drop_down"
        rotation: button.expanded ? 180 : 0
        font.pixelSize: 24

        Behavior on rotation {
            NumberAnimation {
                duration: Tokens.exitDuration
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Tokens.emphasizedDecelerate
            }
        }
    }

    HoverHandler {
        id: hover

        cursorShape: Qt.PointingHandCursor
    }

    TapHandler {
        id: tap

        onTapped: button.clicked()
    }

    Keys.onReturnPressed: button.clicked()
    Keys.onSpacePressed: button.clicked()
}
