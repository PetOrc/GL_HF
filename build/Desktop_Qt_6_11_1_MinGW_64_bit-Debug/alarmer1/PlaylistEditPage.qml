import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property int playlistId: params.playlistId || -1
    property string playlistName: params.playlistName || "Новый плейлист"
    property var playlistManager: null
    property var melodyModel: null
    property var playlistMelodyIds: []

    signal openPage(string page, var params)
    signal closePage()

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
                if (playlistId >= 0 && root.playlistManager) {
                    root.playlistManager.renamePlaylist(playlistId, text)
                }
            }
        }
    }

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

                CustomButton {
                    iconType: "delete"
                    width: 36
                    height: 36
                    buttonColor: "#7d3c3c"
                    anchors.verticalCenter: parent.verticalCenter
                    onClicked: {
                        if (playlistId >= 0 && root.playlistManager) {
                            root.playlistManager.removeMelody(playlistId, index)
                            loadPlaylistMelodies()
                        }
                    }
                }

                Text {
                    text: playlistMelodyIds.length > 0 ? getMelodyName(modelData) : "Нет мелодий"
                    color: "#ffffff"
                    font.pixelSize: 16
                    anchors.verticalCenter: parent.verticalCenter
                }

                Item { width: parent.width - 200; height: 1 }

                CustomButton {
                    iconType: "play"
                    width: 36
                    height: 36
                    anchors.verticalCenter: parent.verticalCenter
                    enabled: playlistMelodyIds.length > 0
                    onClicked: {
                        var url = getMelodyUrl(modelData)
                        if (url) {
                            previewPlayer.setSource(url)
                            previewPlayer.play()
                        }
                    }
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
            root.openPage("melody", {
                forPlaylist: true,
                playlistId: playlistId
            })
        }
    }

    function loadPlaylistMelodies() {
        if (playlistId >= 0 && root.playlistManager) {
            playlistMelodyIds = root.playlistManager.getMelodyIds(playlistId)
            melodiesList.model = playlistMelodyIds
        }
    }

    function getMelodyName(melodyId) {
        if (!root.melodyModel) return "Неизвестно"
        for (var i = 0; i < root.melodyModel.count; i++) {
            if (String(root.melodyModel.get(i).id) === String(melodyId)) {
                return root.melodyModel.get(i).name
            }
        }
        return "Неизвестно"
    }

    function getMelodyUrl(melodyId) {
        if (!root.melodyModel) return ""
        for (var i = 0; i < root.melodyModel.count; i++) {
            if (String(root.melodyModel.get(i).id) === String(melodyId)) {
                return root.melodyModel.get(i).url
            }
        }
        return ""
    }

    Component.onCompleted: {
        loadPlaylistMelodies()
    }

    Connections {
        target: root.playlistManager
        function onPlaylistChanged(index) {
            if (index === playlistId) {
                loadPlaylistMelodies()
            }
        }
    }
}