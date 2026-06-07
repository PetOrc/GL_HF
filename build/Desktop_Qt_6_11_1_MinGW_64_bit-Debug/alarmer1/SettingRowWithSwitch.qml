import QtQuick

Rectangle {
    id: root
    width: parent.width
    height: 60
    radius: 12
    color: "#1a2a24"

    property string label: "Настройка"
    property string value: "Значение"
    property bool switchEnabled: true
    property bool switchChecked: true

    signal clicked()
    signal switchToggled(bool checked)

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            text: root.label
            color: "#ffffff"
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
        }

        Item { width: parent.width - 300; height: 1 }

        Text {
            text: root.value
            color: "#8a9b95"
            font.pixelSize: 14
            anchors.verticalCenter: parent.verticalCenter
        }

        CustomSwitch {
            checked: root.switchChecked
            enabled: root.switchEnabled
            anchors.verticalCenter: parent.verticalCenter
            onToggled: {
                root.switchChecked = newState
                root.switchToggled(newState)
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}