import QtQuick

Rectangle {
    id: root
    height: 80
    radius: 16
    color: "#1a2a24"

    property string alarmTime: "07:00"
    property bool alarmEnabled: true
    property string puzzleType: "slide"
    property string melodyName: "По умолчанию"
    property string vibrationPattern: "default"
    property string duration: "until_stop"

    signal remove()
    signal edit()

    MouseArea {
        anchors.fill: parent
        onClicked: root.edit()
    }

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 4

            Text {
                text: root.alarmTime
                color: "white"
                font.pixelSize: 28
                font.weight: Font.Medium
            }

            Text {
                text: root.melodyName
                color: "#8a9b95"
                font.pixelSize: 12
                visible: !text.includes("По умолчанию")
            }
        }

        Item { width: parent.width - 200 - (root.melodyName !== "По умолчанию" ? 100 : 0); height: 1 }

        CustomSwitch {
            id: alarmSwitch
            checked: root.alarmEnabled
            anchors.verticalCenter: parent.verticalCenter
            onToggled: function(newState) {
                root.alarmEnabled = newState
            }
        }
        CustomButton {
            iconType: "delete"
            width: 36
            height: 36
            buttonColor: "#7d3c3c"
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.remove()
        }
    }
}