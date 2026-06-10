import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property var alarmModel: null
    signal openPage(string page, var params)
    signal closePage()

    Component.onCompleted: {
        if (alarmManager) alarmManager.start()
        if (storageManager && alarmModel) storageManager.loadAlarms(alarmModel)
    }

    function saveAlarms() {
        if (storageManager && alarmModel) storageManager.saveAlarms(alarmModel)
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
            alarmModel: root.alarmModel
        }

        Rectangle { width: parent.width; height: 1; color: "#2a3a34" }
        Text { text: "Мои будильники"; color: "#ffffff"; font.pixelSize: 20; font.weight: Font.Medium }

        ListView {
            width: parent.width
            height: parent.height - 300
            spacing: 12
            clip: true
            model: root.alarmModel
            delegate: AlarmItem {
                width: root.width - 40
                alarmTime: model.timeString
                alarmEnabled: model.enabled
                puzzleType: model.puzzleType || "slide"
                melodyName: "По умолчанию"
                repeatDays: model.repeatDays || ""
                itemIndex: index
                onRemove: {
                    if (root.alarmModel) root.alarmModel.removeAlarm(index)
                }
                onEdit: {
                    root.openPage("edit", {
                        index: index, time: model.timeString, enabled: model.enabled,
                        puzzleType: model.puzzleType || "slide",
                        melodyUrl: model.melodyUrl || "qrc:/sounds/default_alarm.mp3",
                        melodyName: "По умолчанию",
                        vibrationPattern: model.vibrationPattern || "default",
                        duration: model.duration || 0, repeatDays: model.repeatDays || ""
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
            if (root.alarmModel) root.alarmModel.addAlarm()
        }
    }

    CustomButton {
        iconType: "settings"
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: 96
        onClicked: root.openPage("settings", {})
    }
}