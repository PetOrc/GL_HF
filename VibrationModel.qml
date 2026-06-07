import QtQuick

ListModel {
    id: root

    Component.onCompleted: {
        root.append({ "name": "Стандартная", "pattern": "default" })
        root.append({ "name": "Короткая", "pattern": "short" })
        root.append({ "name": "Длинная", "pattern": "long" })
        root.append({ "name": "Пульсирующая", "pattern": "pulse" })
        root.append({ "name": "Двойная", "pattern": "double" })
    }
}