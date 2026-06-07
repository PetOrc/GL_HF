import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property int playlistId: params.playlistId || -1
    property string playlistName: params.playlistName || "Новый плейлист"
    property var playlistMelodies: []

    signal openPage(string page, var params)
    signal closePage()

    MelodyModel { id: melodyModel }

    NavigationBar {
        title: "Редактирование плейлиста"
        onBackClicked: root.closePage()
    }

    Column {
        anchors.fill: parent
        anchors.topMargin: 60
        spacing: 16

        Rectangle {
            width: parent.width
            height: 50
            color: "#1a2a24"

            TextInput {
                text: playlistName
                color: "#ffffff"
                font.pixelSize: 20
                font.weight: Font.Medium
                anchors.centerIn: parent
                onTextChanged: playlistName = text
            }
        }

        ListView {
            width: parent.width
            height: parent.height - 150
            spacing: 8
            clip: true
            model: playlistMelodies
            delegate: MelodyItem {
                width: root.width - 40
                x: 20
                melodyName: model.name
                melodyDuration: model.duration
                onSelected: { /* Выбор мелодии */ }
                onPlayRequested: {
                    previewPlayer.setSource(model.url)
                    previewPlayer.play()
                }
            }
        }
    }

    CustomButton {
        iconType: "add"
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 20
        onClicked: {
            // Открыть выбор мелодии из существующих
            root.openPage("melody", {})
        }
    }

    // Кнопка настроек плейлиста (будет позже)
    CustomButton {
        iconType: "settings"
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: 96
        visible: false
    }
}