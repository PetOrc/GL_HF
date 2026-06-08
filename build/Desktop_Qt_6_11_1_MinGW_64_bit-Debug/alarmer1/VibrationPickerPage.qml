import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentPattern: params.currentPattern || "default"
    signal closePage()

    property var patterns: [
        { name: "Стандартная", pattern: "default", desc: "Равномерная вибрация" },
        { name: "Короткая", pattern: "short", desc: "Короткие импульсы" },
        { name: "Длинная", pattern: "long", desc: "Длинные импульсы" },
        { name: "Пульсирующая", pattern: "pulse", desc: "Быстрые импульсы" },
        { name: "Двойная", pattern: "double", desc: "Двойные удары" }
    ]

    NavigationBar {
        title: "Выбор вибрации"
        onBackClicked: root.closePage()
    }

    ListView {
        anchors.fill: parent
        anchors.topMargin: 60
        anchors.leftMargin: 20
        anchors.rightMargin: 20
        spacing: 8
        clip: true

        model: patterns
        delegate: Rectangle {
            width: parent.width
            height: 70
            radius: 12
            color: currentPattern === modelData.pattern ? "#2a4a3a" : "#1a2a24"

            Column {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 4

                Text {
                    text: modelData.name
                    color: "#ffffff"
                    font.pixelSize: 16
                }

                Text {
                    text: modelData.desc
                    color: "#8a9b95"
                    font.pixelSize: 12
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    currentPattern = modelData.pattern
                    root.closePage()
                }
            }
        }
    }
}