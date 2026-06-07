import QtQuick

Rectangle {
    id: root
    width: parent.width
    height: 60
    color: "#0a1a14"

    property string title: "Заголовок"
    signal backClicked()

    Row {
        anchors.fill: parent
        anchors.margins: 16

        CustomButton {
            iconType: "back"
            width: 40
            height: 40
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.backClicked()
        }

        Text {
            text: root.title
            color: "#ffffff"
            font.pixelSize: 22
            font.weight: Font.Medium
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: parent.left
            anchors.leftMargin: 56
        }
    }
}