import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentType: params.currentType || "slide"
    signal openPage(string page, var params)
    signal closePage()

    NavigationBar {
        title: "Способ выключения"
        onBackClicked: root.closePage()
    }

    ListView {
        anchors.fill: parent
        anchors.topMargin: 60
        spacing: 8
        clip: true
        contentY: 0

        model: [
            { type: "slide", name: "Проведите кнопку", desc: "Проведите ползунок, чтобы выключить", icon: "→" },
            { type: "pincode", name: "Пин-код", desc: "Введите случайный 4-значный код", icon: "●●●●" },
            { type: "math", name: "Математика", desc: "Решите 3 примера подряд", icon: "1+1" },
            { type: "color", name: "Найди цвет", desc: "Нажмите на правильный цвет 3 раза", icon: "🎨" },
            { type: "memory", name: "Повтори последовательность", desc: "Запомните и повторите порядок цветов", icon: "🧠" }
        ]

        delegate: Rectangle {
            width: parent.width - 40
            height: 80
            radius: 12
            color: currentType === modelData.type ? "#2a4a3a" : "#1a2a24"
            x: 20

            Row {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 16

                // Иконка
                Rectangle {
                    width: 48
                    height: 48
                    radius: 24
                    color: "#3d6b57"
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        text: modelData.icon
                        color: "white"
                        font.pixelSize: 24
                        anchors.centerIn: parent
                    }
                }

                // Название и описание
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 4

                    Text {
                        text: modelData.name
                        color: "#ffffff"
                        font.pixelSize: 16
                        font.weight: Font.Medium
                    }

                    Text {
                        text: modelData.desc
                        color: "#8a9b95"
                        font.pixelSize: 12
                    }
                }

                Item { width: parent.width - 280; height: 1 }

                // Галочка выбора
                Rectangle {
                    width: 24
                    height: 24
                    radius: 12
                    color: currentType === modelData.type ? "#5a9b7f" : "transparent"
                    border.color: "#5a9b7f"
                    border.width: 2
                    anchors.verticalCenter: parent.verticalCenter

                    Text {
                        text: "✓"
                        color: "white"
                        font.pixelSize: 14
                        anchors.centerIn: parent
                        visible: currentType === modelData.type
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    currentType = modelData.type
                    root.closePage()
                }
            }
        }
    }
}