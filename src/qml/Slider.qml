// SPDX-License-Identifier: GPL-3.0-only

import QtQuick

Item {
    id: slider

    property real value: 0
    property string icon
    property string label
    property real step: 0.05
    readonly property int trackHeight: 40
    readonly property int handleWidth: 4
    readonly property int handleGap: 6
    readonly property real handleX: Math.round(value * (width - handleWidth))

    signal moved(real value)

    implicitWidth: 240
    implicitHeight: 48
    activeFocusOnTab: true
    opacity: enabled ? 1 : 0.5

    Accessible.role: Accessible.Slider
    Accessible.name: label
    Accessible.onIncreaseAction: slider.change(slider.value + slider.step)
    Accessible.onDecreaseAction: slider.change(slider.value - slider.step)

    function change(next) {
        const clamped = Math.max(0, Math.min(1, next))
        if (clamped === value)
            return
        value = clamped
        moved(clamped)
    }

    Rectangle {
        id: inactive

        x: Math.min(slider.width, slider.handleX + slider.handleWidth + slider.handleGap)
        width: Math.max(0, slider.width - x)
        height: slider.trackHeight
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.secondaryContainer
        topLeftRadius: 2
        bottomLeftRadius: 2
        topRightRadius: Tokens.cornerMedium
        bottomRightRadius: Tokens.cornerMedium

        Rectangle {
            visible: parent.width > 16
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            width: 4
            height: 4
            radius: 2
            color: Theme.onSecondaryContainer
        }
    }

    Rectangle {
        id: active

        width: Math.max(0, slider.handleX - slider.handleGap)
        height: slider.trackHeight
        anchors.verticalCenter: parent.verticalCenter
        color: Theme.primary
        topLeftRadius: Tokens.cornerMedium
        bottomLeftRadius: Tokens.cornerMedium
        topRightRadius: 2
        bottomRightRadius: 2
        visible: width > 0
        clip: true
    }

    Icon {
        visible: slider.icon !== ""
        x: 12
        anchors.verticalCenter: parent.verticalCenter
        name: slider.icon
        color: active.width > 40 ? Theme.onPrimary : Theme.onSecondaryContainer
        font.pixelSize: 24
    }

    Rectangle {
        x: slider.handleX
        width: slider.handleWidth
        height: slider.height
        anchors.verticalCenter: parent.verticalCenter
        radius: 2
        color: Theme.primary
        scale: mouse.pressed ? 0.9 : 1

        Behavior on scale {
            NumberAnimation {
                duration: Tokens.exitDuration
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Tokens.emphasizedDecelerate
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: Tokens.cornerMedium
        color: "transparent"
        border.width: slider.activeFocus ? 2 : 0
        border.color: Theme.primary
    }

    MouseArea {
        id: mouse

        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onPressed: mouse => slider.change(mouse.x / slider.width)
        onPositionChanged: mouse => {
            if (pressed)
                slider.change(mouse.x / slider.width)
        }
    }

    Keys.onLeftPressed: change(value - step)
    Keys.onRightPressed: change(value + step)
}
