// SPDX-License-Identifier: GPL-3.0-only

import QtQuick

Rectangle {
    id: layer

    property bool hovered: false
    property bool pressed: false
    property bool focused: false

    color: Theme.onSurface
    opacity: pressed ? Tokens.pressedOpacity
        : (focused ? Tokens.focusOpacity : (hovered ? Tokens.hoverOpacity : 0))
}
