import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    signal openPage(string page, var params)
    signal closePage()

    AlarmModel {
        id: alarmModel

        // После загрузки модели передаём её в AlarmManager
        Component.onCompleted: {
            if (alarmManager) {
                alarmManager.model = alarmModel
            }
            if (storageManager) {
                storageManager.loadAlarms(alarmModel)
            }
        }
    }

    function saveAlarms() {
        if (storageManager) {
            storageManager.saveAlarms(alarmModel)
        }
    }

    Connections {
        target: alarmModel
        function onRowsInserted() { saveAlarms() }
        function onRowsRemoved() { saveAlarms() }
        function onDataChanged() { saveAlarms() }
    }

    Column {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 24

        TimeDisplay { anchors.horizontalCenter: parent.horizontalCenter }

        NextAlarmInfo {
            id: nextInfo
            anchors.horizontalCenter: parent.horizontalCenter
            alarmModel: alarmModel
        }

        Rectangle { width: parent.width; height: 1; color: "#2a3a34" }
        Text { text: "Мои будильники"; color: "#ffffff"; font.pixelSize: 20; font.weight: Font.Medium }

        ListView {
            id: listView
            width: parent.width
            height: parent.height - 300
            spacing: 12
            clip: true
            model: alarmModel
            delegate: AlarmItem {
                width: root.width - 40
                alarmTime: model.timeString
                alarmEnabled: model.enabled
                puzzleType: model.puzzleType || "slide"
                melodyName: "По умолчанию"
                itemIndex: index
                onRemove: alarmModel.removeAlarm(index)
                onEdit: {
                    root.openPage("edit", {
                        index: index,
                        time: model.timeString,
                        enabled: model.enabled,
                        puzzleType: model.puzzleType || "slide",
                        melodyUrl: "qrc:/sounds/default_alarm.mp3",
                        melodyName: "По умолчанию",
                        vibrationPattern: model.vibrationPattern || "default",
                        duration: model.duration || 0
                    })
                }
            }
        }
    }

    CustomButton {
        iconType: "add"
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 20
        onClicked: {
            alarmModel.addAlarm()
        }
    }

    CustomButton {
        iconType: "settings"
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: 96
        onClicked: {
            root.openPage("settings", {})
        }
    }
}