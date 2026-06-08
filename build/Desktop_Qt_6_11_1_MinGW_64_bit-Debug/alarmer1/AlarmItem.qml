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
    property int itemIndex: 0

    signal remove()
    signal edit()

    Row {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        // Область для клика (время + название мелодии) - убираем Column, используем Item с вертикальным позиционированием
        Item {
            width: 100
            height: parent.height
            anchors.verticalCenter: parent.verticalCenter

            Text {
                id: timeText
                text: root.alarmTime
                color: "white"
                font.pixelSize: 28
                font.weight: Font.Medium
                anchors.top: parent.top
                anchors.topMargin: 8
            }

            Text {
                text: root.melodyName
                color: "#8a9b95"
                font.pixelSize: 12
                anchors.top: timeText.bottom
                anchors.topMargin: 4
                visible: root.melodyName !== "По умолчанию"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: root.edit()
            }
        }

        Item { width: parent.width - 220; height: 1 }

        CustomSwitch {
            id: alarmSwitch
            checked: root.alarmEnabled
            anchors.verticalCenter: parent.verticalCenter
            onToggled: function(state) {
                root.alarmEnabled = state
                var listView = root.parent.parent
                if (listView && listView.model) {
                    listView.model.setProperty(root.itemIndex, "enabled", state)
                }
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