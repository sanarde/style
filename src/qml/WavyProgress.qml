import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property real value: 0
    readonly property int segments: Math.max(0, Math.floor(Math.min(1, Math.max(0, value)) * (width - 6) / 10))
    readonly property real waveEnd: 3 + 10 * segments

    implicitWidth: 204
    implicitHeight: 14

    Accessible.role: Accessible.ProgressBar
    Accessible.name: Math.round(value * 100) + "%"

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: Theme.outlineVariant
            strokeWidth: 4
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathSvg {
                path: "M" + root.waveEnd + " 7 L" + (root.width - 3) + " 7"
            }
        }

        ShapePath {
            strokeColor: Theme.primary
            strokeWidth: 4
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: root.segments > 0 ? "M3 7 q5 -5 10 0" + " t10 0".repeat(root.segments - 1) : ""
            }
        }
    }

    Rectangle {
        x: root.width - 5
        y: 5
        width: 4
        height: 4
        radius: 2
        color: Theme.primary
    }
}
