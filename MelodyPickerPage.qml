import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentUrl: params.currentUrl || ""
    property string currentName: params.currentName || ""
    property bool forPlaylist: params.forPlaylist || false
    property int playlistId: params.playlistId || -1
    signal openPage(string page, var params)
    signal closePage()

    MelodyModel { id: melodyModel }
    PlaylistModel { id: playlistModel }

    property bool melodiesExpanded: true
    property bool playlistsExpanded: false

    NavigationBar {
        title: "Выбор мелодии"
        onBackClicked: root.closePage()
    }

    Flickable {
        anchors.fill: parent
        anchors.topMargin: 60
        contentHeight: contentColumn.height + 40
        clip: true

        Column {
            id: contentColumn
            width: parent.width - 40
            x: 20
            spacing: 20

            // Список мелодий
            Column {
                width: parent.width
                spacing: 8

                Rectangle {
                    width: parent.width
                    height: 50
                    radius: 12
                    color: "#1a2a24"

                    Row {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 12

                        Text {
                            text: "Мелодии"
                            color: "#ffffff"
                            font.pixelSize: 18
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Item { width: parent.width - 150; height: 1 }

                        Text {
                            text: melodiesExpanded ? "▼" : "▶"
                            color: "#5a9b7f"
                            font.pixelSize: 18
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: melodiesExpanded = !melodiesExpanded
                    }
                }

                Column {
                    visible: melodiesExpanded
                    width: parent.width
                    spacing: 8

                    Repeater {
                        model: melodyModel
                        delegate: Rectangle {
                            width: parent.width
                            height: 60
                            radius: 12
                            color: mouseArea.containsMouse ? "#2a3a34" : "#1a2a24"

                            Row {
                                anchors.fill: parent
                                anchors.margins: 12
                                spacing: 12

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

                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 4
                                    Text {
                                        text: model.name
                                        color: currentUrl === model.url ? "#5a9b7f" : "#ffffff"
                                        font.pixelSize: 16
                                    }
                                    Text {
                                        text: model.duration
                                        color: "#8a9b95"
                                        font.pixelSize: 12
                                        visible: model.duration !== ""
                                    }
                                }

                                Item { width: parent.width - 250; height: 1 }

                                Text {
                                    text: model.duration
                                    color: "#8a9b95"
                                    font.pixelSize: 14
                                    anchors.verticalCenter: parent.verticalCenter
                                    visible: model.duration !== ""
                                }
                            }

                            MouseArea {
                                id: mouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: {
                                    if (forPlaylist && playlistId >= 0) {
                                        // Добавляем в плейлист
                                        playlistModel.addMelodyToPlaylist(playlistId, model.id)
                                        root.closePage()
                                    } else {
                                        // Выбираем мелодию для будильника
                                        currentUrl = model.url
                                        currentName = model.name
                                        root.closePage()
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 50
                        radius: 12
                        color: "#2a3a34"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 12

                            Text {
                                text: "+ Добавить мелодию"
                                color: "#5a9b7f"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                // TODO: Открыть системный диалог выбора файлов
                                console.log("Выбор файлов мелодий")
                            }
                        }
                    }
                }
            }

            // Список плейлистов
            Column {
                width: parent.width
                spacing: 8

                Rectangle {
                    width: parent.width
                    height: 50
                    radius: 12
                    color: "#1a2a24"

                    Row {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 12

                        Text {
                            text: "Плейлисты"
                            color: "#ffffff"
                            font.pixelSize: 18
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Item { width: parent.width - 150; height: 1 }

                        Text {
                            text: playlistsExpanded ? "▼" : "▶"
                            color: "#5a9b7f"
                            font.pixelSize: 18
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: playlistsExpanded = !playlistsExpanded
                    }
                }

                Column {
                    visible: playlistsExpanded
                    width: parent.width
                    spacing: 8

                    Repeater {
                        model: playlistModel
                        delegate: Rectangle {
                            width: parent.width
                            height: 60
                            radius: 12
                            color: "#1a2a24"

                            Row {
                                anchors.fill: parent
                                anchors.margins: 16
                                spacing: 12

                                Column {
                                    anchors.verticalCenter: parent.verticalCenter
                                    spacing: 4
                                    Text {
                                        text: model.name
                                        color: "#ffffff"
                                        font.pixelSize: 16
                                    }
                                    Text {
                                        text: model.melodyCount + " мелодий"
                                        color: "#8a9b95"
                                        font.pixelSize: 12
                                    }
                                }

                                Item { width: parent.width - 200; height: 1 }

                                Text {
                                    text: "›"
                                    color: "#5a9b7f"
                                    font.pixelSize: 24
                                    anchors.verticalCenter: parent.verticalCenter
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (forPlaylist) {
                                        // Выбираем плейлист как источник
                                        currentUrl = "playlist:" + model.id
                                        currentName = model.name
                                        root.closePage()
                                    } else {
                                        // Открываем редактор плейлиста
                                        root.openPage("playlist", {
                                            playlistId: model.id,
                                            playlistName: model.name
                                        })
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        width: parent.width
                        height: 50
                        radius: 12
                        color: "#2a3a34"

                        Row {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 12

                            Text {
                                text: "+ Новый плейлист"
                                color: "#5a9b7f"
                                font.pixelSize: 16
                                anchors.verticalCenter: parent.verticalCenter
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                var newName = "Плейлист " + (playlistModel.count + 1)
                                playlistModel.addPlaylist(newName)
                            }
                        }
                    }
                }
            }
        }
    }
}