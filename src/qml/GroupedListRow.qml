import QtQuick
import QtQuick.Layouts

Pressable {
    id: root

    readonly property bool isGroupedListRow: true
    property bool first: false
    property bool last: false
    property bool primary: false
    property string title
    property string subtitle
    property Component leading
    readonly property color contentColor: primary ? Theme.onPrimaryContainer : Theme.onSecondaryContainer

    color: primary ? Theme.primaryContainer : Theme.secondaryContainer
    hoverColor: Qt.alpha(contentColor, 0.08)
    label: title
    topLeftRadius: first ? 24 : 4
    topRightRadius: first ? 24 : 4
    bottomLeftRadius: last ? 24 : 4
    bottomRightRadius: last ? 24 : 4
    implicitWidth: 320
    implicitHeight: Math.max(64, layout.implicitHeight + 24)
    Layout.fillWidth: true

    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 24
        spacing: 16

        Loader {
            active: root.leading !== null
            sourceComponent: root.leading
            visible: active
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                Layout.fillWidth: true
                text: root.title
                color: root.contentColor
                font: Type.title
                elide: Text.ElideRight
            }

            Text {
                Layout.fillWidth: true
                visible: root.subtitle
                text: root.subtitle
                color: root.contentColor
                font: Type.body
                elide: Text.ElideRight
            }
        }
    }
}
