import QtQuick

Column {
    id: root
    spacing: 4

    property alias hours: hourText.text
    property alias minutes: minuteText.text

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 8

        Text {
            id: hourText
            text: "12"
            color: "#ffffff"
            font.pixelSize: 72
            font.weight: Font.Medium
        }

        Text {
            text: ":"
            color: "#5a9b7f"
            font.pixelSize: 72
            font.weight: Font.Medium
        }

        Text {
            id: minuteText
            text: "00"
            color: "#ffffff"
            font.pixelSize: 72
            font.weight: Font.Medium
        }
    }

    Timer {
        id: timer
        interval: 1000
        running: true
        repeat: true
        onTriggered: updateTime()
    }

    Component.onCompleted: updateTime()

    function updateTime() {
        var now = new Date()
        hourText.text = String(now.getHours()).padStart(2, '0')
        minuteText.text = String(now.getMinutes()).padStart(2, '0')
    }
}