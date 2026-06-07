import QtQuick

Rectangle {
    id: root
    height: 60
    radius: 12
    color: "#1a2a24"

    property string playlistName: "Плейлист"
    property int melodyCount: 0

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 4

            Text {
                text: root.playlistName
                color: "#ffffff"
                font.pixelSize: 16
            }

            Text {
                text: root.melodyCount + " мелодий"
                color: "#8a9b95"
                font.pixelSize: 12
            }
        }

        Item { width: parent.width - 200; height: 1 }

        Text {
            text: "›"
            color: "#5a9b7f"
            font.pixelSize: 24
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            // Открыть редактирование плейлиста
        }
    }
}