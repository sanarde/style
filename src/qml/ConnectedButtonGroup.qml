import QtQuick

Row {
    id: root

    property var model: []
    property int currentIndex: -1

    signal activated(int index)

    spacing: 2

    Repeater {
        model: root.model

        Pressable {
            id: button

            required property int index
            required property string modelData
            readonly property bool selected: index === root.currentIndex
            readonly property color contentColor: selected ? Theme.onPrimary : Theme.onSecondaryContainer
            readonly property real leftRadius: selected || index === 0 ? 20 : 8
            readonly property real rightRadius: selected || index === root.model.length - 1 ? 20 : 8

            color: selected ? Theme.primary : Theme.secondaryContainer
            hoverColor: Qt.alpha(contentColor, 0.1)
            label: modelData
            topLeftRadius: leftRadius
            bottomLeftRadius: leftRadius
            topRightRadius: rightRadius
            bottomRightRadius: rightRadius
            implicitHeight: 40
            implicitWidth: text.implicitWidth + 48

            Text {
                id: text
                anchors.centerIn: parent
                text: button.modelData
                color: button.contentColor
                font: Type.label
            }

            onClicked: {
                root.currentIndex = index
                root.activated(index)
            }
        }
    }
}
