import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property int playlistId: params.playlistId || -1
    property string playlistName: params.playlistName || "Новый плейлист"
    property var playlistMelodies: params.playlistMelodies || []

    signal openPage(string page, var params)
    signal closePage()

    // Навигация
    Rectangle {
        width: parent.width
        height: 60
        color: "#0a1a14"

        CustomButton {
            iconType: "back"
            width: 40
            height: 40
            anchors.left: parent.left
            anchors.leftMargin: 16
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.closePage()
        }

        TextInput {
            id: nameInput
            text: playlistName
            color: "#ffffff"
            font.pixelSize: 20
            font.weight: Font.Medium
            anchors.centerIn: parent
            onTextChanged: playlistName = text
        }
    }

    // Список мелодий в плейлисте
    ListView {
        id: melodiesList
        anchors.fill: parent
        anchors.topMargin: 60
        anchors.bottomMargin: 80
        spacing: 8
        clip: true
        model: playlistMelodies

        delegate: Rectangle {
            width: parent.width - 40
            height: 60
            radius: 12
            color: "#1a2a24"
            x: 20

            Row {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 12

                CustomButton {
                    iconType: "delete"
                    width: 36
                    height: 36
                    buttonColor: "#7d3c3c"
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        playlistMelodies.splice(index, 1)
                        melodiesList.model = playlistMelodies
                    }
                }

                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 4
                    Text {
                        text: model.name
                        color: "#ffffff"
                        font.pixelSize: 16
                    }
                    Text {
                        text: model.duration || "0:30"
                        color: "#8a9b95"
                        font.pixelSize: 12
                    }
                }

                Item { width: parent.width - 200; height: 1 }

                CustomButton {
                    iconType: "play"
                    width: 36
                    height: 36
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        previewPlayer.setSource(model.url)
                        previewPlayer.play()
                    }
                }
            }
        }
    }

    // Кнопка добавления мелодии
    CustomButton {
        iconType: "add"
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.margins: 20
        onClicked: {
            root.openPage("melody", {
                forPlaylist: true,
                playlistId: playlistId
            })
        }
    }
}