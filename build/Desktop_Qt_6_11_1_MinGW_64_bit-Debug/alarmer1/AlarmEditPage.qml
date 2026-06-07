import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    signal openPage(string page, variant params)
    signal closePage()

    property int editIndex: params.index !== undefined ? params.index : -1
    property string alarmTime: params.time !== undefined ? params.time : "07:00"
    property bool alarmEnabled: params.enabled !== undefined ? params.enabled : true
    property string puzzleType: params.puzzleType !== undefined ? params.puzzleType : "slide"
    property string melodyUrl: params.melodyUrl !== undefined ? params.melodyUrl : "qrc:/sounds/default_alarm.mp3"
    property string melodyName: params.melodyName !== undefined ? params.melodyName : "По умолчанию"
    property string vibrationPattern: params.vibrationPattern !== undefined ? params.vibrationPattern : "default"
    property string duration: params.duration !== undefined ? params.duration : "until_stop"

    // ... остальной код

    function getPuzzleName(type) {
        var names = {
            "slide": "Проведите кнопку",
            "pincode": "Пин-код",
            "math": "Математика",
            "color": "Найди цвет",
            "memory": "Повтори последовательность"
        }
        return names[type] !== undefined ? names[type] : type
    }

    function getVibrationName(pattern) {
        var names = {
            "default": "Стандартная",
            "short": "Короткая",
            "long": "Длинная",
            "pulse": "Пульсирующая",
            "double": "Двойная"
        }
        return names[pattern] !== undefined ? names[pattern] : pattern
    }

    function getDurationName(dur) {
        var names = {
            "until_stop": "До выключения",
            "once": "Один раз",
            "infinite": "Бесконечно"
        }
        return names[dur] !== undefined ? names[dur] : dur
    }

    // Компоненты должны быть объявлены правильно
    Component {
        id: settingRowComponent
        SettingRow {}
    }

    Component {
        id: settingRowWithSwitchComponent
        SettingRowWithSwitch {}
    }
}