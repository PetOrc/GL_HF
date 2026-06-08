import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    signal openPage(string page, var params)
    signal closePage()
    property alias alarmModel: alarmModel

    AlarmModel {
        id: alarmModel
        onRowsInserted: nextInfo.updateNextAlarm()
        onRowsRemoved: nextInfo.updateNextAlarm()
        onDataChanged: nextInfo.updateNextAlarm()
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
                alarmTime: model.time
                alarmEnabled: model.enabled
                puzzleType: model.puzzleType || "slide"
                melodyName: model.melodyName || "По умолчанию"
                itemIndex: index
                onRemove: {
                    alarmModel.remove(index)
                }
                onEdit: {
                    root.openPage("edit", {
                        index: index,
                        time: model.time,
                        enabled: model.enabled,
                        puzzleType: model.puzzleType || "slide",
                        melodyUrl: model.melodyUrl || "qrc:/sounds/default_alarm.mp3",
                        melodyName: model.melodyName || "По умолчанию",
                        vibrationPattern: model.vibrationPattern || "default",
                        duration: model.duration || "until_stop"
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
            root.openPage("edit", {
                index: -1, time: "07:00", enabled: true,
                puzzleType: "slide", melodyUrl: "qrc:/sounds/default_alarm.mp3",
                melodyName: "По умолчанию", vibrationPattern: "default", duration: "until_stop"
            })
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