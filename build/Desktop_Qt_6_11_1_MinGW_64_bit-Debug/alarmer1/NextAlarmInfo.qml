import QtQuick

Column {
    id: root
    spacing: 8

    property var alarmModel: null

    Text {
        text: "Следующий будильник"
        color: "#8a9b95"
        font.pixelSize: 14
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Text {
        id: nextAlarmText
        text: "--:--"
        color: "#5a9b7f"
        font.pixelSize: 28
        font.weight: Font.Medium
        anchors.horizontalCenter: parent.horizontalCenter
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: updateNextAlarm()
    }

    onAlarmModelChanged: {
        updateNextAlarm()
    }

    function updateNextAlarm() {
        if (!alarmModel) return

        var now = new Date()
        var currentMinutes = now.getHours() * 60 + now.getMinutes()
        var nextTime = null
        var nextDiff = Infinity

        for (var i = 0; i < alarmModel.count; i++) {
            var item = alarmModel.get(i)
            if (!item.enabled) continue

            var timeParts = item.time.split(":")
            var alarmMinutes = parseInt(timeParts[0]) * 60 + parseInt(timeParts[1])
            var diff = alarmMinutes - currentMinutes
            if (diff < 0) diff += 24 * 60

            if (diff < nextDiff) {
                nextDiff = diff
                nextTime = item.time
            }
        }

        if (nextTime) {
            nextAlarmText.text = nextTime + " (через " + formatTime(nextDiff) + ")"
        } else {
            nextAlarmText.text = "Нет будильников"
        }
    }

    function formatTime(minutes) {
        var hours = Math.floor(minutes / 60)
        var mins = minutes % 60
        if (hours > 0) return hours + " ч " + mins + " мин"
        return mins + " мин"
    }
}