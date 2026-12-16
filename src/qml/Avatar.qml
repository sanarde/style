import QtQuick

Rectangle {
    id: root

    property int size: 40
    property string icon
    property bool filled: false
    property string text
    property color contentColor: Theme.onPrimary

    implicitWidth: size
    implicitHeight: size
    radius: width / 2
    color: Theme.primary

    Icon {
        anchors.centerIn: parent
        visible: root.icon
        name: root.icon
        filled: root.filled
        color: root.contentColor
        font.pixelSize: root.size * 0.6
    }

    Text {
        anchors.centerIn: parent
        visible: !root.icon
        text: root.text
        color: root.contentColor
        font.pixelSize: root.size * 0.4
        font.weight: Type.label.weight
    }
}
