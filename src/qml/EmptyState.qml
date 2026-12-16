import QtQuick

Column {
    id: root

    property string icon
    property string title
    property string subtitle
    property color color: Theme.secondaryContainer
    property color contentColor: Theme.onSecondaryContainer

    spacing: 12

    Avatar {
        anchors.horizontalCenter: parent.horizontalCenter
        size: 88
        icon: root.icon
        filled: true
        color: root.color
        contentColor: root.contentColor
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        horizontalAlignment: Text.AlignHCenter
        text: root.title
        color: Theme.onSurface
        font: Type.title
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        horizontalAlignment: Text.AlignHCenter
        visible: root.subtitle
        text: root.subtitle
        color: Theme.onSurfaceVariant
        font: Type.body
    }
}
