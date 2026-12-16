import QtQuick
import QtQuick.Layouts

ColumnLayout {
    id: root

    function updatePositions() {
        const rows = []
        for (const item of children) {
            if (item.isGroupedListRow)
                rows.push(item)
        }
        for (let i = 0; i < rows.length; ++i) {
            rows[i].first = i === 0
            rows[i].last = i === rows.length - 1
        }
    }

    spacing: 2

    onChildrenChanged: updatePositions()
}
