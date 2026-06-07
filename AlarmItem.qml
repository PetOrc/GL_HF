import QtQuick
import QtQuick.Controls

Rectangle {
    id: root

    property string alarmTime: "07:00"
    property bool alarmEnabled: true
    signal remove()

    width: parent.width
    height: 80
    radius: 16
    color: "#1a2a24"

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16

        Text {
            text: root.alarmTime
            color: "white"
            font.pixelSize: 32
            anchors.verticalCenter: parent.verticalCenter
        }

        Item {
            width: parent.width - 200
            height: 1
        }

        Switch {
            checked: root.alarmEnabled
            onToggled: {
                root.alarmEnabled = checked
            }
        }

        Rectangle {
            width: 36
            height: 36
            radius: 18
            color: "#7d3c3c"
            anchors.verticalCenter: parent.verticalCenter

            Text {
                text: "×"
                color: "white"
                font.pixelSize: 24
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    root.remove()
                }
            }
        }
    }
}