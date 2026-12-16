import QtQuick

Item {
    id: root

    property string title
    property string subtitle
    default property alias actions: actionRow.data

    implicitWidth: 360
    implicitHeight: 152

    Row {
        id: actionRow
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 12
        anchors.rightMargin: 12
        spacing: 4
    }

    Column {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 24
        anchors.rightMargin: 24
        anchors.bottomMargin: 20
        spacing: 4

        Text {
            width: parent.width
            text: root.title
            color: Theme.onSurface
            font: Type.appBarTitle
            elide: Text.ElideRight
        }

        Text {
            width: parent.width
            visible: root.subtitle
            text: root.subtitle
            color: Theme.onSurfaceVariant
            font: Type.body
            elide: Text.ElideRight
        }
    }
}
