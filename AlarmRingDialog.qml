import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs

Dialog {
    id: root
    title: "Будильник!"
    modal: true
    standardButtons: Dialog.Ok

    width: 300
    height: 200

    Label {
        text: "Время вставать!\n" + new Date().toLocaleTimeString()
        anchors.centerIn: parent
        font.pixelSize: 20
        horizontalAlignment: Text.AlignHCenter
    }

    onAccepted: {
        // Звук остановлен в Main.qml
    }
}