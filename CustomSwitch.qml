import QtQuick

Rectangle {
    id: root
    width: 52
    height: 32
    radius: 16
    color: enabled ? (checked ? "#3d6b57" : "#2a2a2a") : "#1a1a1a"
    border.color: enabled ? (checked ? "#5a9b7f" : "#3a3a3a") : "#2a2a2a"
    border.width: 1

    property alias isChecked: root.checked  // переименуем, чтобы не конфликтовало
    property bool checked: false
    property bool switchEnabled: true
    signal toggled(bool newState)

    Rectangle {
        id: thumb
        width: 26
        height: 26
        radius: 13
        color: "#ffffff"
        anchors.verticalCenter: parent.verticalCenter
        x: root.checked ? root.width - width - 3 : 3

        Behavior on x {
            NumberAnimation { duration: 150; easing.type: Easing.InOutQuad }
        }
    }

    Behavior on color {
        ColorAnimation { duration: 150 }
    }

    MouseArea {
        anchors.fill: parent
        enabled: root.switchEnabled
        onClicked: {
            root.checked = !root.checked
            root.toggled(root.checked)
        }
    }
}