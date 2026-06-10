import QtQuick
import QtQuick.Controls

Dialog {
    id: root
    modal: true
    property string puzzleType: "slide"
    property int snoozeMinutes: 5
    width: parent ? parent.width : 400
    height: parent ? parent.height : 600
    x: 0; y: 0
    background: Rectangle { color: "#0a1a14" }

    signal snooze()

    Loader {
        id: puzzleLoader
        anchors.fill: parent
        anchors.bottomMargin: 70
        sourceComponent: getPuzzleComponent(puzzleType)
    }

    Rectangle {
        width: 120
        height: 50
        radius: 25
        color: "#2a3a34"
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter

        Text {
            text: "Отложить " + snoozeMinutes + " мин"
            color: "#ffffff"
            font.pixelSize: 16
            anchors.centerIn: parent
        }

        MouseArea {
            anchors.fill: parent
            onClicked: {
                root.snooze()
                root.close()
            }
        }
    }

    function getPuzzleComponent(type) {
        var comps = { "slide": slideComp, "pincode": pincodeComp, "math": mathComp, "color": colorComp, "memory": memoryComp }
        return comps[type] || slideComp
    }

    Component {
        id: slideComp
        Rectangle {
            color: "#0a1a14"
            Text { text: "Время вставать!"; color: "#5a9b7f"; font.pixelSize: 24; anchors.top: parent.top; anchors.topMargin: 50; anchors.horizontalCenter: parent.horizontalCenter }
            Rectangle {
                id: track
                width: parent.width - 80
                height: 70
                radius: 35
                color: "#2a3a34"
                anchors.centerIn: parent

                Rectangle {
                    id: thumb
                    width: 60
                    height: 60
                    radius: 30
                    color: "#5a9b7f"
                    x: 0
                    y: 5
                    Text { text: "→"; color: "white"; font.pixelSize: 32; anchors.centerIn: parent }
                }

                DragHandler {
                    id: drag
                    target: thumb
                    xAxis.minimum: 0
                    xAxis.maximum: track.width - 60
                    onActiveChanged: {
                        if (!active && thumb.x >= xAxis.maximum - 10) {
                            root.accept()
                            root.close()
                        } else if (!active) {
                            thumb.x = 0
                        }
                    }
                }

                Text { text: "Проведите, чтобы выключить"; color: "#8a9b95"; anchors.centerIn: parent; font.pixelSize: 16 }
            }
        }
    }

    Component {
        id: pincodeComp
        Rectangle {
            color: "#0a1a14"
            property string correctCode: Math.floor(1000 + Math.random() * 9000).toString()
            property string enteredCode: ""
            Column {
                anchors.centerIn: parent; spacing: 32
                Text { text: "Код: " + correctCode; color: "#5a9b7f"; font.pixelSize: 32; anchors.horizontalCenter: parent.horizontalCenter }
                Row {
                    anchors.horizontalCenter: parent.horizontalCenter; spacing: 16
                    Repeater {
                        model: 4
                        Rectangle {
                            width: 60; height: 60; radius: 8; color: "#1a2a24"; border.color: "#5a9b7f"; border.width: 2
                            Text { text: enteredCode.length > index ? enteredCode[index] : ""; color: "white"; font.pixelSize: 28; anchors.centerIn: parent }
                        }
                    }
                }
                Grid {
                    columns: 3; spacing: 16; anchors.horizontalCenter: parent.horizontalCenter
                    Repeater {
                        model: ["1","2","3","4","5","6","7","8","9","","0","⌫"]
                        Rectangle {
                            width: 80; height: 80; radius: 40; color: "#2a3a34"
                            Text { text: modelData; color: "white"; font.pixelSize: 32; anchors.centerIn: parent }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === "⌫") enteredCode = enteredCode.slice(0, -1)
                                    else if (modelData !== "" && enteredCode.length < 4) {
                                        enteredCode += modelData
                                        if (enteredCode.length === 4 && enteredCode === correctCode) {
                                            root.accept()
                                            root.close()
                                        } else if (enteredCode.length === 4) enteredCode = ""
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: mathComp
        Rectangle {
            color: "#0a1a14"
            property int correctAnswers: 0
            property var currentProblem: generateProblem()
            function generateProblem() {
                var ops = ["+", "-", "*"]
                var op = ops[Math.floor(Math.random() * 3)]
                var a, b, ans
                if (op === "+") { a = Math.floor(Math.random() * 50) + 1; b = Math.floor(Math.random() * 50) + 1; ans = a + b }
                else if (op === "-") { a = Math.floor(Math.random() * 50) + 30; b = Math.floor(Math.random() * a); ans = a - b }
                else { a = Math.floor(Math.random() * 10) + 1; b = Math.floor(Math.random() * 10) + 1; ans = a * b }
                return { text: a + " " + op + " " + b + " = ?", answer: ans }
            }
            Column {
                anchors.centerIn: parent; spacing: 40
                Text { text: "Решите: " + currentProblem.text; color: "white"; font.pixelSize: 28; anchors.horizontalCenter: parent.horizontalCenter }
                Text { text: "Правильных ответов: " + correctAnswers + "/3"; color: "#5a9b7f"; font.pixelSize: 18; anchors.horizontalCenter: parent.horizontalCenter }
                Grid {
                    columns: 2; spacing: 20; anchors.horizontalCenter: parent.horizontalCenter
                    Repeater {
                        model: [currentProblem.answer - 1, currentProblem.answer, currentProblem.answer + 1, currentProblem.answer + 2]
                        Rectangle {
                            width: 100; height: 70; radius: 12; color: "#2a3a34"
                            Text { text: modelData; color: "white"; font.pixelSize: 28; anchors.centerIn: parent }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === currentProblem.answer) {
                                        correctAnswers++
                                        if (correctAnswers >= 3) {
                                            root.accept()
                                            root.close()
                                        } else currentProblem = generateProblem()
                                    } else { correctAnswers = 0; currentProblem = generateProblem() }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: colorComp
        Rectangle {
            color: "#0a1a14"
            property int completed: 0
            property var colors: [
                { name: "КРАСНЫЙ", color: "#ff4444" }, { name: "СИНИЙ", color: "#4444ff" },
                { name: "ЗЕЛЁНЫЙ", color: "#44ff44" }, { name: "ЖЁЛТЫЙ", color: "#ffff44" },
                { name: "ФИОЛЕТОВЫЙ", color: "#ff44ff" }, { name: "ОРАНЖЕВЫЙ", color: "#ff8844" }
            ]
            property var shuffledColors: []
            property string targetColor: ""
            function shuffleArray(arr) {
                for (var i = arr.length - 1; i > 0; i--) {
                    var j = Math.floor(Math.random() * (i + 1));
                    [arr[i], arr[j]] = [arr[j], arr[i]];
                }
                return arr
            }
            function reset() {
                shuffledColors = shuffleArray([...colors])
                targetColor = colors[Math.floor(Math.random() * colors.length)].name
            }
            Component.onCompleted: reset()
            Column {
                anchors.centerIn: parent; spacing: 30
                Text { text: "Нажмите на " + targetColor; color: "#5a9b7f"; font.pixelSize: 28; anchors.horizontalCenter: parent.horizontalCenter }
                Grid {
                    columns: 3; spacing: 20; anchors.horizontalCenter: parent.horizontalCenter
                    Repeater {
                        model: shuffledColors
                        Rectangle {
                            width: 90; height: 90; radius: 12; color: modelData.color
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData.name === targetColor) {
                                        completed++
                                        if (completed >= 3) {
                                            root.accept()
                                            root.close()
                                        } else reset()
                                    } else reset()
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: memoryComp
        Rectangle {
            color: "#0a1a14"
            property var sequence: []
            property var userInput: []
            property bool isPlaying: false
            property var colorItems: [
                { name: "Красный", color: "#ff4444" }, { name: "Синий", color: "#4444ff" },
                { name: "Зелёный", color: "#44ff44" }, { name: "Жёлтый", color: "#ffff44" }
            ]
            function generateSequence() {
                sequence = []
                for (var i = 0; i < 5; i++) sequence.push(Math.floor(Math.random() * 4))
                userInput = []
                playSequence()
            }
            function playSequence() {
                isPlaying = true
                var idx = 0
                var timer = Qt.createQmlObject('import QtQuick; Timer { interval: 800; repeat: true }', parent)
                timer.triggered.connect(function() {
                    if (idx >= sequence.length) { timer.stop(); timer.destroy(); isPlaying = false; return }
                    highlightColor(sequence[idx])
                    idx++
                })
                timer.start()
            }
            function highlightColor(idx) {
                var rect = colorRects.itemAt(idx)
                if (rect) {
                    rect.scale = 1.2
                    var timer = Qt.createQmlObject('import QtQuick; Timer { interval: 300 }', parent)
                    timer.triggered.connect(function() { rect.scale = 1; timer.destroy() })
                    timer.start()
                }
            }
            function checkInput(idx) {
                if (isPlaying) return
                highlightColor(idx)
                if (idx === sequence[userInput.length]) {
                    userInput.push(idx)
                    if (userInput.length === sequence.length) {
                        root.accept()
                        root.close()
                    }
                } else { userInput = []; playSequence() }
            }
            Component.onCompleted: generateSequence()
            Grid {
                columns: 2; spacing: 20; anchors.centerIn: parent
                Repeater {
                    id: colorRects
                    model: colorItems
                    Rectangle {
                        width: 130; height: 130; radius: 16; color: modelData.color
                        scale: 1; Behavior on scale { NumberAnimation { duration: 200 } }
                        MouseArea { anchors.fill: parent; onClicked: checkInput(index) }
                    }
                }
            }
            Text {
                text: isPlaying ? "Смотрите..." : "Повторите последовательность"
                color: "#8a9b95"; font.pixelSize: 16
                anchors.bottom: parent.bottom; anchors.bottomMargin: 100; anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}