import QtQuick

Rectangle {
    id: root
    width: parent.width
    height: 60
    radius: 12
    color: "#1a2a24"

    property string label: "Настройка"
    property string value: "Значение"
    signal clicked()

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

        Item { width: parent.width - 200; height: 1 }

        Text {
            text: root.value
            color: "#8a9b95"
            font.pixelSize: 14
            anchors.verticalCenter: parent.verticalCenter
        }

        Text {
            text: "›"
            color: "#5a9b7f"
            font.pixelSize: 24
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}