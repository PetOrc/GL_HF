import QtQuick

Rectangle {
    id: root
    height: 60
    radius: 12
    color: mouseArea.containsMouse ? "#2a3a34" : "#1a2a24"

    property string melodyName: "Мелодия"
    property string melodyDuration: "0:30"
    property bool isSelected: false
    property bool isPlaying: false

    signal selected()
    signal playRequested()

    Row {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 12

        CustomButton {
            iconType: root.isPlaying ? "pause" : "play"
            width: 36
            height: 36
            anchors.verticalCenter: parent.verticalCenter
            onClicked: {
                root.isPlaying = !root.isPlaying
                root.playRequested()
            }
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 4

            Text {
                text: root.melodyName
                color: root.isSelected ? "#5a9b7f" : "#ffffff"
                font.pixelSize: 16
            }

            Text {
                text: root.melodyDuration
                color: "#8a9b95"
                font.pixelSize: 12
                visible: root.melodyDuration !== ""
            }
        }

        Item { width: parent.width - 200; height: 1 }

        Text {
            text: root.melodyDuration !== "" ? root.melodyDuration : ""
            color: "#8a9b95"
            font.pixelSize: 14
            anchors.verticalCenter: parent.verticalCenter
            visible: root.melodyDuration !== ""
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.selected()
    }
}