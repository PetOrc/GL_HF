import QtQuick

ListModel {
    id: root

    function addAlarm() {
        var now = new Date()
        var hours = now.getHours()
        var minutes = now.getMinutes() + 1
        if (minutes >= 60) {
            minutes = 0
            hours++
        }
        if (hours >= 24) hours = 0

        var timeStr = String(hours).padStart(2, '0') + ":" + String(minutes).padStart(2, '0')

        root.append({
            "time": timeStr,
            "enabled": true,
            "puzzleType": "slide",
            "melodyUrl": "qrc:/sounds/default_alarm.mp3",
            "melodyName": "По умолчанию",
            "vibrationPattern": "default",
            "duration": "until_stop"
        })
    }

    // Тестовые данные
    Component.onCompleted: {
        root.append({"time": "07:30", "enabled": true, "puzzleType": "slide",
                    "melodyUrl": "qrc:/sounds/default_alarm.mp3", "melodyName": "По умолчанию",
                    "vibrationPattern": "default", "duration": "until_stop"})
        root.append({"time": "09:00", "enabled": false, "puzzleType": "math",
                    "melodyUrl": "qrc:/sounds/default_alarm.mp3", "melodyName": "По умолчанию",
                    "vibrationPattern": "short", "duration": "once"})
    }
}