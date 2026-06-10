import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property int playlistId: params.playlistId || -1
    property string playlistName: params.playlistName || "Новый плейлист"
    property var playlistMelodyIds: []

    signal openPage(string page, var params)
    signal closePage()

    MelodyModel { id: melodyModel }
    PlaylistModel { id: playlistModel }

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
            onTextChanged: {
                playlistName = text
                if (playlistId >= 0) {
                    playlistModel.renamePlaylist(playlistId, text)
                }
            }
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
        model: playlistMelodyIds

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

                // Кнопка удаления
                CustomButton {
                    iconType: "delete"
                    width: 36
                    height: 36
                    buttonColor: "#7d3c3c"
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        if (playlistId >= 0) {
                            playlistModel.removeMelodyFromPlaylist(playlistId, index)
                            loadPlaylistMelodies()
                        }
                    }
                }

                // Название мелодии (нужно найти по id)
                Text {
                    text: getMelodyName(modelData)
                    color: "#ffffff"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                }

                Item { width: parent.width - 200; height: 1 }

                // Кнопка воспроизведения
                CustomButton {
                    iconType: "play"
                    width: 36
                    height: 36
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        var url = getMelodyUrl(modelData)
                        if (url) {
                            previewPlayer.setSource(url)
                            previewPlayer.play()
                        }
                    }
                }
            }

            // Drag-and-drop для переупорядочивания
            DragHandler {
                id: dragHandler
                onActiveChanged: {
                    if (!active) {
                        // TODO: реализовать перемещение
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

    // Загрузка мелодий плейлиста
    function loadPlaylistMelodies() {
        if (playlistId >= 0) {
            playlistMelodyIds = playlistModel.getMelodyIds(playlistId)
            melodiesList.model = playlistMelodyIds
        }
    }

    function getMelodyName(melodyId) {
        for (var i = 0; i < melodyModel.count; i++) {
            if (melodyModel.get(i).id === melodyId) {
                return melodyModel.get(i).name
            }
        }
        return "Неизвестно"
    }

    function getMelodyUrl(melodyId) {
        for (var i = 0; i < melodyModel.count; i++) {
            if (melodyModel.get(i).id === melodyId) {
                return melodyModel.get(i).url
            }
        }
        return ""
    }

    Component.onCompleted: {
        loadPlaylistMelodies()
    }

    Connections {
        target: playlistModel
        function onPlaylistChanged(index) {
            if (index === playlistId) {
                loadPlaylistMelodies()
            }
        }
    }
}