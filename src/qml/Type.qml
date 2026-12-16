pragma Singleton
import QtQuick

QtObject {
    readonly property font headline: Qt.font({pixelSize: 30, weight: Font.Bold})
    readonly property font title: Qt.font({pixelSize: 18, weight: Font.DemiBold})
    readonly property font appBarTitle: Qt.font({pixelSize: 32, weight: Font.Bold})
    readonly property font label: Qt.font({pixelSize: 14, weight: Font.Medium})
    readonly property font body: Qt.font({pixelSize: 14, weight: Font.Normal})
}
