import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    width: parent.width
    height: 60
    radius: 12
    color: "#1a2a24"

    property string label: "Настройка"
    property string value: "Значение"
    property bool switchEnabled: true
    property bool switchChecked: true

    signal clicked()
    signal switchToggled(bool checked)

    RowLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 12

        Text {
            text: root.label
            color: "#ffffff"
            font.pixelSize: 16
            Layout.fillWidth: false
        }

        Item { Layout.fillWidth: true; height: 1 }

        Text {
            text: root.value
            color: "#8a9b95"
            font.pixelSize: 14
        }

        CustomSwitch {
            checked: root.switchChecked
            switchEnabled: root.switchEnabled
            onToggled: function(state) {
                root.switchChecked = state
                root.switchToggled(state)
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.clicked()
    }
}