import QtQuick

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentDays: params.currentDays || ""
    signal closePage()
    signal daysSelected(string days)

    property var weekDays: [
        { name: "ПН", key: "mon", full: "Понедельник" },
        { name: "ВТ", key: "tue", full: "Вторник" },
        { name: "СР", key: "wed", full: "Среда" },
        { name: "ЧТ", key: "thu", full: "Четверг" },
        { name: "ПТ", key: "fri", full: "Пятница" },
        { name: "СБ", key: "sat", full: "Суббота" },
        { name: "ВС", key: "sun", full: "Воскресенье" }
    ]

    property var selectedDays: []

    function initSelectedDays() {
        selectedDays = []
        if (!currentDays) return
        var daysArray = currentDays.split(",")
        for (var i = 0; i < weekDays.length; i++) {
            if (daysArray.indexOf(weekDays[i].key) !== -1) {
                selectedDays.push(weekDays[i].key)
            }
        }
    }

    NavigationBar {
        title: "Повторение"
        onBackClicked: root.closePage()
    }

    Column {
        anchors.fill: parent
        anchors.topMargin: 60
        anchors.margins: 20
        spacing: 16

        Text {
            text: "Выберите дни недели"
            color: "#ffffff"
            font.pixelSize: 18
            font.weight: Font.Medium
        }

        Grid {
            width: parent.width
            columns: 4
            spacing: 12

            Repeater {
                model: weekDays
                Rectangle {
                    width: (parent.width - 36) / 4
                    height: 60
                    radius: 12
                    color: selectedDays.indexOf(modelData.key) !== -1 ? "#3d6b57" : "#1a2a24"
                    border.color: "#5a9b7f"
                    border.width: selectedDays.indexOf(modelData.key) !== -1 ? 0 : 1

                    Column {
                        anchors.centerIn: parent
                        spacing: 4
                        Text {
                            text: modelData.name
                            color: selectedDays.indexOf(modelData.key) !== -1 ? "#ffffff" : "#8a9b95"
                            font.pixelSize: 20
                            font.weight: Font.Medium
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            text: modelData.full
                            color: "#8a9b95"
                            font.pixelSize: 10
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            var idx = selectedDays.indexOf(modelData.key)
                            if (idx === -1) {
                                selectedDays.push(modelData.key)
                            } else {
                                selectedDays.splice(idx, 1)
                            }
                        }
                    }
                }
            }
        }

        Rectangle {
            width: parent.width
            height: 50
            radius: 25
            color: "#3d6b57"
            anchors.horizontalCenter: parent.horizontalCenter

            Text {
                text: "Сохранить"
                color: "white"
                font.pixelSize: 18
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    var daysStr = selectedDays.join(",")
                    root.daysSelected(daysStr)
                    root.closePage()
                }
            }
        }
    }

    Component.onCompleted: initSelectedDays()
}