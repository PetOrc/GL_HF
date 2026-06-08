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
        id: timer
        interval: 1000
        running: true
        repeat: true
        onTriggered: updateNextAlarm()
    }

    function updateNextAlarm() {
        if (!root.alarmModel) {
            nextAlarmText.text = "Загрузка..."
            return
        }

        // Используем rowCount() для C++ модели
        var count = root.alarmModel.rowCount ? root.alarmModel.rowCount() : 0
        if (count === 0) {
            nextAlarmText.text = "Нет будильников"
            return
        }

        var now = new Date()
        var currentMinutes = now.getHours() * 60 + now.getMinutes()
        var nextTime = null
        var nextDiff = Infinity

        for (var i = 0; i < count; i++) {
            // Получаем данные через вызов функции
            var timeStr = root.alarmModel.get(i, "timeString")
            var enabled = root.alarmModel.get(i, "enabled")

            if (!enabled) continue
            if (!timeStr) continue

            var parts = timeStr.toString().split(":")
            if (parts.length < 2) continue

            var alarmMinutes = parseInt(parts[0]) * 60 + parseInt(parts[1])
            var diff = alarmMinutes - currentMinutes
            if (diff < 0) diff += 1440

            if (diff < nextDiff) {
                nextDiff = diff
                nextTime = timeStr.toString()
            }
        }

        if (nextTime) {
            var hours = Math.floor(nextDiff / 60)
            var mins = nextDiff % 60
            var timeText = hours > 0 ? hours + " ч " + mins + " мин" : mins + " мин"
            nextAlarmText.text = nextTime + " (через " + timeText + ")"
        } else {
            nextAlarmText.text = "Нет будильников"
        }
    }
}