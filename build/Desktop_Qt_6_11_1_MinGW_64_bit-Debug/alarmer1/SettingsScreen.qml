import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    signal closePage()

    NavigationBar {
        title: "Настройки"
        onBackClicked: root.closePage()
    }

    Column {
        anchors.fill: parent
        anchors.topMargin: 60
        anchors.margins: 20
        spacing: 16

        // Темы (пока заглушка)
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
                    text: "Тема"
                    color: "#ffffff"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                }
                Item { width: parent.width - 200; height: 1 }
                Text {
                    text: "Тёмная"
                    color: "#8a9b95"
                    font.pixelSize: 14
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        // По умолчанию (заглушка)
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
                    text: "Настройки по умолчанию"
                    color: "#ffffff"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                }
                Item { width: parent.width - 200; height: 1 }
                Text {
                    text: "В разработке"
                    color: "#8a9b95"
                    font.pixelSize: 14
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
}