import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Dialogs
import alarmer1

Window {
    id: root
    width: 400
    height: 600
    visible: true
    title: "Будильник"
    color: "#0f1115"

    property var alarmPlayer: null

    // Список будильников
    ListView {
        id: listView
        objectName: "listView"
        anchors.fill: parent
        anchors.margins: 16
        spacing: 16
        model: AlarmModel {}
        delegate: AlarmItem {
            width: ListView.view.width
            alarmTime: model.time
            alarmEnabled: model.enabled
            onRemove: {
                model.remove(index)
            }
        }
    }

    // Кнопка добавления
    Rectangle {
        width: 60
        height: 60
        radius: 30
        color: "#3d6b57"
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 20

        Text {
            text: "+"
            color: "white"
            font.pixelSize: 40
            anchors.centerIn: parent
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                listView.model.addAlarm()
            }
        }
    }

    // Функция проверки будильников
    function checkAlarms(player) {
        var now = new Date()
        var currentTime = String(now.getHours()).padStart(2, '0') + ":" + String(now.getMinutes()).padStart(2, '0')

        for (var i = 0; i < listView.model.count; i++) {
            var item = listView.model.get(i)
            if (item.enabled && item.time === currentTime) {
                console.log("🔔 БУДИЛЬНИК СРАБОТАЛ! Время:", currentTime)
                alarmPlayer = player
                player.play()
                alarmRingDialog.open()
                break
            }
        }
    }

    // Диалог срабатывания
    AlarmRingDialog {
        id: alarmRingDialog
        onAccepted: {
            if (alarmPlayer) {
                alarmPlayer.stop()
                alarmPlayer = null
            }
        }
    }
}