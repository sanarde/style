import QtQuick

Rectangle {
    id: root

    property var model: []
    property int currentIndex: 0

    signal activated(int index)

    color: Theme.surfaceHigh
    implicitWidth: 360
    implicitHeight: 64

    Row {
        anchors.centerIn: parent
        spacing: 8

        Repeater {
            model: root.model

            Pressable {
                id: item

                required property int index
                required property var modelData
                readonly property bool active: index === root.currentIndex
                readonly property color contentColor: active ? Theme.onSecondaryContainer : Theme.onSurfaceVariant

                color: active ? Theme.secondaryContainer : "transparent"
                hoverColor: Qt.alpha(contentColor, 0.1)
                label: modelData.text
                radius: active ? height / 2 : 12
                implicitHeight: 40
                implicitWidth: active ? content.implicitWidth + 32 : 56

                Behavior on implicitWidth {
                    SpringAnimation { spring: 5; damping: 0.35; epsilon: 0.5 }
                }

                Row {
                    id: content
                    anchors.centerIn: parent
                    spacing: 8

                    Icon {
                        name: item.modelData.icon
                        filled: item.active
                        color: item.contentColor
                        scale: item.active ? 1 : 0.9

                        Behavior on scale {
                            SpringAnimation { spring: 5; damping: 0.3; epsilon: 0.001 }
                        }

                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        visible: opacity > 0
                        opacity: item.active ? 1 : 0
                        text: item.modelData.text
                        color: item.contentColor
                        font: Type.label
                        anchors.verticalCenter: parent.verticalCenter

                        Behavior on opacity {
                            NumberAnimation { duration: 150 }
                        }
                    }
                }

                onClicked: {
                    root.currentIndex = index
                    root.activated(index)
                }
            }
        }
    }
}
