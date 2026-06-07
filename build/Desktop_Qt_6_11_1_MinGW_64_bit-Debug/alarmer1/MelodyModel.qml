import QtQuick

ListModel {
    id: root

    Component.onCompleted: {
        root.append({ "name": "По умолчанию", "url": "qrc:/sounds/default_alarm.mp3", "duration": "0:30" })
        root.append({ "name": "Рассвет", "url": "qrc:/sounds/alarm.mp3", "duration": "1:15" })
        root.append({ "name": "Морской прибой", "url": "", "duration": "2:00" })
        root.append({ "name": "Классический", "url": "", "duration": "0:45" })
        root.append({ "name": "Электроника", "url": "", "duration": "1:30" })
    }
}