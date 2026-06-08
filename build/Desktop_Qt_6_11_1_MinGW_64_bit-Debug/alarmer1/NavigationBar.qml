import QtQuick

Rectangle {
    id: root
    width: parent.width
    height: 60
    color: "#0a1a14"

    property string title: "Заголовок"
    signal backClicked()

    // Убираем Row, используем позиционирование через anchors
    CustomButton {
        iconType: "back"
        width: 40
        height: 40
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        onClicked: root.backClicked()
    }

    Text {
        text: root.title
        color: "#ffffff"
        font.pixelSize: 22
        font.weight: Font.Medium
        anchors.centerIn: parent
    }
}