import QtQuick

Row {
    id: root

    required property Window window
    property string minimizeLabel: "Minimize"
    property string maximizeLabel: "Maximize"
    property string restoreLabel: "Restore"
    property string closeLabel: "Close"
    readonly property bool maximized: window.visibility === Window.Maximized

    spacing: 12

    IconButton {
        icon: "remove"
        iconSize: 20
        label: root.minimizeLabel
        iconColor: Theme.onSurface
        onClicked: root.window.showMinimized()
    }

    IconButton {
        icon: "crop_square"
        iconSize: 20
        label: root.maximized ? root.restoreLabel : root.maximizeLabel
        iconColor: Theme.onSurface
        onClicked: root.maximized ? root.window.showNormal() : root.window.showMaximized()
    }

    IconButton {
        icon: "close"
        iconSize: 20
        label: root.closeLabel
        color: Theme.primary
        hoverColor: Qt.alpha(Theme.onPrimary, Tokens.hoverOpacity)
        iconColor: Theme.onPrimary
        onClicked: root.window.close()
    }
}
