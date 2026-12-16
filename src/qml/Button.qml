import QtQuick

Pressable {
    id: root

    property string text
    property string icon
    property bool tonal: false
    readonly property color contentColor: tonal ? Theme.onSecondaryContainer : Theme.onPrimary

    color: tonal ? Theme.secondaryContainer : Theme.primary
    hoverColor: Qt.alpha(contentColor, 0.1)
    label: text
    implicitHeight: 40
    implicitWidth: content.implicitWidth + (icon ? 16 : 24) + 24

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 8

        Icon {
            visible: root.icon
            name: root.icon
            color: root.contentColor
            font.pixelSize: 18
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: root.text
            color: root.contentColor
            font: Type.label
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
