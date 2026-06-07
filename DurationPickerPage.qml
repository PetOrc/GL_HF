import QtQuick

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentDuration: params.currentDuration || "until_stop"
    signal closePage()

    property var durations: [
        { name: "До выключения", value: "until_stop", desc: "Будильник будет звонить, пока вы не выключите" },
        { name: "Один раз", value: "once", desc: "Мелодия прозвучит один раз" },
        { name: "Бесконечно", value: "infinite", desc: "Мелодия будет повторяться бесконечно" }
    ]

    NavigationBar {
        title: "Длительность сигнала"
        onBackClicked: root.closePage()
    }

    ListView {
        anchors.fill: parent
        anchors.topMargin: 60
        spacing: 8
        clip: true

        model: durations
        delegate: Rectangle {
            width: parent.width - 40
            height: 70
            radius: 12
            color: currentDuration === modelData.value ? "#2a4a3a" : "#1a2a24"
            x: 20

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
                    currentDuration = modelData.value
                    root.closePage()
                }
            }
        }
    }
}