import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    signal openPage(string page, variant params)
    signal closePage()

    property int editIndex: params && params.index !== undefined ? params.index : -1
    property string alarmTime: params && params.time !== undefined ? params.time : "07:00"
    property bool alarmEnabled: params && params.enabled !== undefined ? params.enabled : true
    property string puzzleType: params && params.puzzleType !== undefined ? params.puzzleType : "slide"
    property string melodyUrl: params && params.melodyUrl !== undefined ? params.melodyUrl : "qrc:/sounds/default_alarm.mp3"
    property string melodyName: params && params.melodyName !== undefined ? params.melodyName : "По умолчанию"
    property string vibrationPattern: params && params.vibrationPattern !== undefined ? params.vibrationPattern : "default"
    property string duration: params && params.duration !== undefined ? params.duration : "until_stop"
    property string repeatDays: params && params.repeatDays !== undefined ? params.repeatDays : ""
    property int volumeValue: 70

    // Навигационная панель
    Rectangle {
        width: parent.width
        height: 60
        color: "#0a1a14"

        CustomButton {
            iconType: "back"
            width: 40
            height: 40
            anchors.left: parent.left
            anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.closePage()
        }

        Text {
            text: editIndex === -1 ? "Новый будильник" : "Редактирование"
            color: "#ffffff"
            font.pixelSize: 22
            font.weight: Font.Medium
            anchors.centerIn: parent
        }
    }

    Flickable {
        anchors.fill: parent
        anchors.topMargin: 60
        contentHeight: contentCol.height + 40
        clip: true

        Column {
            id: contentCol
            width: parent.width - 40
            x: 20
            spacing: 24

            // Выбор времени
            Rectangle {
                width: 280
                height: 280
                radius: 140
                color: "#1a2a24"
                anchors.horizontalCenter: parent.horizontalCenter

                Column {
                    anchors.centerIn: parent
                    spacing: 8

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 4

                        Text {
                            id: hourText
                            text: alarmTime.split(":")[0]
                            color: "#ffffff"
                            font.pixelSize: 64
                            font.weight: Font.Medium
                        }

                        Text {
                            text: ":"
                            color: "#5a9b7f"
                            font.pixelSize: 64
                        }

                        Text {
                            id: minuteText
                            text: alarmTime.split(":")[1]
                            color: "#ffffff"
                            font.pixelSize: 64
                            font.weight: Font.Medium
                        }
                    }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 40

                        Column {
                            Text { text: "Час"; color: "#8a9b95"; font.pixelSize: 12 }
                            Rectangle {
                                width: 80; height: 40; radius: 8; color: "#2a3a34"
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        var hour = parseInt(hourText.text)
                                        hour = (hour + 1) % 24
                                        hourText.text = String(hour).padStart(2, '0')
                                    }
                                }
                                Text { text: "+"; color: "#5a9b7f"; font.pixelSize: 24; anchors.centerIn: parent }
                            }
                            Rectangle {
                                width: 80; height: 40; radius: 8; color: "#2a3a34"
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        var hour = parseInt(hourText.text)
                                        hour = (hour - 1 + 24) % 24
                                        hourText.text = String(hour).padStart(2, '0')
                                    }
                                }
                                Text { text: "-"; color: "#5a9b7f"; font.pixelSize: 24; anchors.centerIn: parent }
                            }
                        }

                        Column {
                            Text { text: "Мин"; color: "#8a9b95"; font.pixelSize: 12 }
                            Rectangle {
                                width: 80; height: 40; radius: 8; color: "#2a3a34"
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        var minute = parseInt(minuteText.text)
                                        minute = (minute + 1) % 60
                                        minuteText.text = String(minute).padStart(2, '0')
                                    }
                                }
                                Text { text: "+"; color: "#5a9b7f"; font.pixelSize: 24; anchors.centerIn: parent }
                            }
                            Rectangle {
                                width: 80; height: 40; radius: 8; color: "#2a3a34"
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        var minute = parseInt(minuteText.text)
                                        minute = (minute - 1 + 60) % 60
                                        minuteText.text = String(minute).padStart(2, '0')
                                    }
                                }
                                Text { text: "-"; color: "#5a9b7f"; font.pixelSize: 24; anchors.centerIn: parent }
                            }
                        }
                    }
                }
            }

            // Повторение
            Rectangle {
                width: parent.width
                height: 60
                radius: 12
                color: "#1a2a24"

                Row {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Text {
                        text: "Повторение"
                        color: "#ffffff"
                        font.pixelSize: 16
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Item { width: parent.width - 200; height: 1 }

                    Text {
                        text: getRepeatDaysDisplay(repeatDays)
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
                    onClicked: {
                        root.openPage("repeatDays", { currentDays: repeatDays })
                    }
                }
            }

            // Мелодия
            Rectangle {
                width: parent.width
                height: 60
                radius: 12
                color: "#1a2a24"

                Row {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Text {
                        text: "Мелодия"
                        color: "#ffffff"
                        font.pixelSize: 16
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Item { width: parent.width - 200; height: 1 }

                    Text {
                        text: melodyName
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
                    onClicked: {
                        root.openPage("melody", {
                            currentUrl: melodyUrl,
                            currentName: melodyName
                        })
                    }
                }
            }

            // Выключение (головоломка)
            Rectangle {
                width: parent.width
                height: 60
                radius: 12
                color: "#1a2a24"

                Row {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Text {
                        text: "Выключение"
                        color: "#ffffff"
                        font.pixelSize: 16
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Item { width: parent.width - 300; height: 1 }

                    Text {
                        text: getPuzzleName(puzzleType)
                        color: "#8a9b95"
                        font.pixelSize: 14
                        anchors.verticalCenter: parent.verticalCenter
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                root.openPage("puzzle", { currentType: puzzleType })
                            }
                        }
                    }

                    CustomSwitch {
                        checked: true
                        anchors.verticalCenter: parent.verticalCenter
                        onToggled: function(newState) {
                            if (!newState) {
                                console.log("Предупреждение: выключить будильник будет невозможно!")
                            }
                        }
                    }
                }
            }

            // Вибрация
            Rectangle {
                width: parent.width
                height: 60
                radius: 12
                color: "#1a2a24"

                Row {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Text {
                        text: "Вибрация"
                        color: "#ffffff"
                        font.pixelSize: 16
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Item { width: parent.width - 300; height: 1 }

                    Text {
                        text: getVibrationName(vibrationPattern)
                        color: "#8a9b95"
                        font.pixelSize: 14
                        anchors.verticalCenter: parent.verticalCenter
                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                root.openPage("vibration", { currentPattern: vibrationPattern })
                            }
                        }
                    }

                    CustomSwitch {
                        checked: true
                        anchors.verticalCenter: parent.verticalCenter
                        onToggled: function(newState) {}
                    }
                }
            }

            // Длительность
            Rectangle {
                width: parent.width
                height: 60
                radius: 12
                color: "#1a2a24"

                Row {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    Text {
                        text: "Длительность"
                        color: "#ffffff"
                        font.pixelSize: 16
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    Item { width: parent.width - 200; height: 1 }

                    Text {
                        text: getDurationName(duration)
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
                    onClicked: {
                        root.openPage("duration", { currentDuration: duration })
                    }
                }
            }

            // Громкость
            Column {
                width: parent.width
                spacing: 8

                Text {
                    text: "Громкость"
                    color: "#ffffff"
                    font.pixelSize: 16
                }

                Rectangle {
                    width: parent.width
                    height: 30
                    color: "transparent"

                    Rectangle {
                        id: sliderBg
                        width: parent.width
                        height: 4
                        radius: 2
                        color: "#2a3a34"
                        anchors.verticalCenter: parent.verticalCenter

                        Rectangle {
                            id: sliderFill
                            width: sliderBg.width * (volumeValue / 100)
                            height: parent.height
                            radius: 2
                            color: "#5a9b7f"
                        }
                    }

                    Rectangle {
                        id: sliderHandle
                        width: 20
                        height: 20
                        radius: 10
                        color: "#ffffff"
                        border.color: "#5a9b7f"
                        border.width: 2
                        anchors.verticalCenter: parent.verticalCenter
                        x: (sliderBg.width * (volumeValue / 100)) - 10
                    }

                    MouseArea {
                        id: volumeMouse
                        anchors.fill: parent
                        onPositionChanged: function(mouse) {
                            if (pressed) {
                                var percent = (mouse.x) / sliderBg.width
                                volumeValue = Math.min(100, Math.max(0, Math.round(percent * 100)))
                                sliderFill.width = sliderBg.width * (volumeValue / 100)
                                sliderHandle.x = (sliderBg.width * (volumeValue / 100)) - 10
                                if (appPlayer) appPlayer.audioOutput.volume = volumeValue / 100
                            }
                        }
                    }
                }
            }

            // Кнопка сохранения
            Rectangle {
                width: parent.width
                height: 50
                radius: 25
                color: "#3d6b57"

                Text {
                    text: "Сохранить"
                    color: "white"
                    font.pixelSize: 18
                    anchors.centerIn: parent
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: saveAndClose()
                }
            }

            Item { height: 40; width: 1 }
        }
    }

    function saveAndClose() {
        var timeStr = hourText.text + ":" + minuteText.text

        var alarmModelObj = null
        var obj = root.parent
        while (obj) {
            if (obj.alarmModel) {
                alarmModelObj = obj.alarmModel
                break
            }
            obj = obj.parent
        }

        if (alarmModelObj) {
            if (editIndex === -1) {
                alarmModelObj.addAlarm()
                var newIndex = alarmModelObj.rowCount() - 1
                alarmModelObj.setProperty(newIndex, "timeString", timeStr)
                alarmModelObj.setProperty(newIndex, "repeatDays", repeatDays)
                alarmModelObj.setProperty(newIndex, "puzzleType", puzzleType)
                alarmModelObj.setProperty(newIndex, "melodyUrl", melodyUrl)
                alarmModelObj.setProperty(newIndex, "vibrationPattern", vibrationPattern)
                alarmModelObj.setProperty(newIndex, "duration", duration)
                alarmModelObj.setProperty(newIndex, "volume", volumeValue)
            } else {
                alarmModelObj.setProperty(editIndex, "timeString", timeStr)
                alarmModelObj.setProperty(editIndex, "repeatDays", repeatDays)
                alarmModelObj.setProperty(editIndex, "puzzleType", puzzleType)
                alarmModelObj.setProperty(editIndex, "melodyUrl", melodyUrl)
                alarmModelObj.setProperty(editIndex, "vibrationPattern", vibrationPattern)
                alarmModelObj.setProperty(editIndex, "duration", duration)
                alarmModelObj.setProperty(editIndex, "volume", volumeValue)
            }
        }

        root.closePage()
    }

    function getRepeatDaysDisplay(days) {
        if (!days || days === "") return "Никогда"
        var names = { "mon": "Пн", "tue": "Вт", "wed": "Ср", "thu": "Чт", "fri": "Пт", "sat": "Сб", "sun": "Вс" }
        var result = []
        var daysArray = days.split(",")
        for (var i = 0; i < daysArray.length; i++) {
            if (names[daysArray[i]]) result.push(names[daysArray[i]])
        }
        return result.join(" ")
    }

    function getPuzzleName(type) {
        var names = {
            "slide": "Проведите кнопку",
            "pincode": "Пин-код",
            "math": "Математика",
            "color": "Найди цвет",
            "memory": "Повтори последовательность"
        }
        return names[type] || type
    }

    function getVibrationName(pattern) {
        var names = {
            "default": "Стандартная",
            "short": "Короткая",
            "long": "Длинная",
            "pulse": "Пульсирующая",
            "double": "Двойная"
        }
        return names[pattern] || pattern
    }

    function getDurationName(dur) {
        var names = {
            "until_stop": "До выключения",
            "once": "Один раз",
            "custom": "Пользовательская"
        }
        return names[dur] || dur
    }
}