import QtQuick

ListModel {
    id: root

    Component.onCompleted: {
        root.append({ "id": 0, "name": "Мой плейлист", "melodyCount": 0, "melodies": [] })
    }
}