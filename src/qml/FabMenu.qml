import QtQuick
import QtQuick.Layouts

Item {
    id: root

    property string icon: "add"
    property var actions: []
    property bool open: false

    signal triggered(int index)

    implicitWidth: 56
    implicitHeight: 56
    z: open ? 1000 : 0

    onOpenChanged: scrim.origin = root.mapFromItem(null, 0, 0)
    Component.onCompleted: scrim.origin = root.mapFromItem(null, 0, 0)

    Rectangle {
        id: scrim

        property point origin

        z: -1
        x: origin.x
        y: origin.y
        width: root.Window.width
        height: root.Window.height
        color: Qt.alpha(Theme.onSurface, 0.32)
        opacity: root.open ? 1 : 0
        visible: opacity > 0

        Behavior on opacity {
            NumberAnimation { duration: 150 }
        }

        TapHandler {
            onTapped: root.open = false
        }
    }

    ColumnLayout {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        spacing: 8

        Repeater {
            model: root.actions

            Pressable {
                id: action

                required property int index
                required property var modelData

                Layout.alignment: Qt.AlignRight
                color: Theme.primaryContainer
                hoverColor: Qt.alpha(Theme.onPrimaryContainer, 0.1)
                label: modelData.text
                implicitHeight: 56
                implicitWidth: content.implicitWidth + 48
                opacity: root.open ? 1 : 0
                visible: opacity > 0

                Behavior on opacity {
                    NumberAnimation { duration: 150 }
                }

                Row {
                    id: content
                    anchors.centerIn: parent
                    spacing: 8

                    Icon {
                        name: action.modelData.icon
                        color: Theme.onPrimaryContainer
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Text {
                        text: action.modelData.text
                        color: Theme.onPrimaryContainer
                        font: Type.label
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }

                onClicked: {
                    root.triggered(index)
                    root.open = false
                }
            }
        }

        Pressable {
            Layout.alignment: Qt.AlignRight
            color: root.open ? Theme.primary : Theme.primaryContainer
            hoverColor: Qt.alpha(root.open ? Theme.onPrimary : Theme.onPrimaryContainer, 0.1)
            label: root.open ? "Close" : "Menu"
            radius: root.open ? 28 : 16
            implicitWidth: 56
            implicitHeight: 56

            Icon {
                anchors.centerIn: parent
                name: root.open ? "close" : root.icon
                color: root.open ? Theme.onPrimary : Theme.onPrimaryContainer
            }

            onClicked: root.open = !root.open
        }
    }
}
