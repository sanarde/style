import QtQuick

Pressable {
    id: root

    property string icon
    property bool filled: false
    property int iconSize: 24
    property color iconColor: Theme.onSurfaceVariant

    implicitWidth: 40
    implicitHeight: 40

    Icon {
        anchors.centerIn: parent
        name: root.icon
        filled: root.filled
        color: root.iconColor
        font.pixelSize: root.iconSize
    }
}
