import QtQuick
import QtQuick.Controls
import alarmer1

Rectangle {
    id: root
    color: "#0a1a14"

    property int alarmId: -1
    property string alarmTime: ""
    property string alarmName: ""
    property string puzzleType: "slide"
    property string melodyName: ""

    signal stop()
    signal snooze()

    Column {
        anchors.centerIn: parent
        spacing: 30

        Text {
            text: alarmTime
            color: "#ffffff"
            font.pixelSize: 72
            font.weight: Font.Medium
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: alarmName
            color: "#5a9b7f"
            font.pixelSize: 20
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: melodyName
            color: "#8a9b95"
            font.pixelSize: 14
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Loader {
            id: puzzleLoader
            anchors.horizontalCenter: parent.horizontalCenter
            sourceComponent: getPuzzleComponent(puzzleType)
            onLoaded: {
                if (item) item.puzzleSolved.connect(stop)
            }
        }
    }

    Row {
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 40
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 30

        Rectangle {
            width: 120; height: 50; radius: 25; color: "#2a3a34"
            Text { text: "Отложить"; color: "white"; anchors.centerIn: parent; font.pixelSize: 18 }
            MouseArea {
                anchors.fill: parent
                onClicked: root.snooze()
            }
        }

        Rectangle {
            width: 120; height: 50; radius: 25; color: "#7d3c3c"
            Text { text: "Выключить"; color: "white"; anchors.centerIn: parent; font.pixelSize: 18 }
            MouseArea {
                anchors.fill: parent
                onClicked: root.stop()
            }
        }
    }

    function getPuzzleComponent(type) {
        var comps = {
            "slide": slidePuzzle, "pincode": pincodePuzzle,
            "math": mathPuzzle, "color": colorPuzzle, "memory": memoryPuzzle
        }
        return comps[type] || slidePuzzle
    }

    Component {
        id: slidePuzzle
        Rectangle {
            width: 300; height: 80; radius: 40; color: "#2a3a34"
            property alias puzzleSolved: drag.puzzleSolved
            Rectangle {
                id: thumb; width: 70; height: 70; radius: 35; color: "#5a9b7f"
                x: drag.x; y: 5
                Text { text: "→"; color: "white"; font.pixelSize: 32; anchors.centerIn: parent }
            }
            DragHandler {
                id: drag
                property bool puzzleSolved: false
                target: thumb
                xAxis.minimum: 0; xAxis.maximum: 230
                onActiveChanged: {
                    if (!active && thumb.x >= xAxis.maximum - 10) puzzleSolved = true
                    else if (!active) thumb.x = 0
                }
            }
            Text { text: "Проведите, чтобы выключить"; color: "#8a9b95"; anchors.centerIn: parent; font.pixelSize: 16 }
        }
    }

    Component {
        id: pincodePuzzle
        Rectangle {
            width: 300; height: 400
            property bool puzzleSolved: false
            property string correctCode: Math.floor(1000 + Math.random() * 9000).toString()
            property string enteredCode: ""
            Column {
                anchors.centerIn: parent; spacing: 20
                Text { text: "Код: " + correctCode; color: "#5a9b7f"; font.pixelSize: 28 }
                Row { spacing: 10
                    Repeater {
                        model: 4
                        Rectangle {
                            width: 50; height: 50; radius: 8; color: "#1a2a24"; border.color: "#5a9b7f"; border.width: 2
                            Text { text: enteredCode.length > index ? enteredCode[index] : ""; color: "white"; font.pixelSize: 24; anchors.centerIn: parent }
                        }
                    }
                }
                Grid {
                    columns: 3; spacing: 10
                    Repeater {
                        model: ["1","2","3","4","5","6","7","8","9","","0","⌫"]
                        Rectangle {
                            width: 60; height: 60; radius: 30; color: "#2a3a34"
                            Text { text: modelData; color: "white"; font.pixelSize: 24; anchors.centerIn: parent }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === "⌫") enteredCode = enteredCode.slice(0, -1)
                                    else if (modelData !== "" && enteredCode.length < 4) {
                                        enteredCode += modelData
                                        if (enteredCode.length === 4 && enteredCode === correctCode)
                                            puzzleSolved = true
                                        else if (enteredCode.length === 4) enteredCode = ""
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
        id: mathPuzzle
        Rectangle {
            width: 300; height: 300
            property bool puzzleSolved: false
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
                anchors.centerIn: parent; spacing: 20
                Text { text: currentProblem.text; color: "white"; font.pixelSize: 24 }
                Text { text: "Правильных: " + correctAnswers + "/3"; color: "#5a9b7f"; font.pixelSize: 16 }
                Grid {
                    columns: 2; spacing: 10
                    Repeater {
                        model: [currentProblem.answer - 1, currentProblem.answer, currentProblem.answer + 1, currentProblem.answer + 2]
                        Rectangle {
                            width: 80; height: 50; radius: 12; color: "#2a3a34"
                            Text { text: modelData; color: "white"; font.pixelSize: 20; anchors.centerIn: parent }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === currentProblem.answer) {
                                        correctAnswers++
                                        if (correctAnswers >= 3) puzzleSolved = true
                                        else currentProblem = generateProblem()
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
        id: colorPuzzle
        Rectangle {
            width: 300; height: 300
            property bool puzzleSolved: false
            property int completed: 0
            property var colors: [
                { name: "КРАСНЫЙ", color: "#ff4444" },
                { name: "СИНИЙ", color: "#4444ff" },
                { name: "ЗЕЛЁНЫЙ", color: "#44ff44" },
                { name: "ЖЁЛТЫЙ", color: "#ffff44" },
                { name: "ФИОЛЕТОВЫЙ", color: "#ff44ff" },
                { name: "ОРАНЖЕВЫЙ", color: "#ff8844" }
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
                anchors.centerIn: parent; spacing: 20
                Text { text: "Нажмите на " + targetColor; color: "#5a9b7f"; font.pixelSize: 24 }
                Grid {
                    columns: 3; spacing: 10
                    Repeater {
                        model: shuffledColors
                        Rectangle {
                            width: 80; height: 80; radius: 12; color: modelData.color
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData.name === targetColor) {
                                        completed++
                                        if (completed >= 3) puzzleSolved = true
                                        else reset()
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
        id: memoryPuzzle
        Rectangle {
            width: 300; height: 300
            property bool puzzleSolved: false
            property var sequence: []
            property var userInput: []
            property bool isPlaying: false
            property var colorItems: [
                { name: "Красный", color: "#ff4444" },
                { name: "Синий", color: "#4444ff" },
                { name: "Зелёный", color: "#44ff44" },
                { name: "Жёлтый", color: "#ffff44" }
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
                    if (userInput.length === sequence.length) puzzleSolved = true
                } else { userInput = []; playSequence() }
            }
            Component.onCompleted: generateSequence()
            Grid {
                columns: 2; spacing: 10; anchors.centerIn: parent
                Repeater {
                    id: colorRects
                    model: colorItems
                    Rectangle {
                        width: 100; height: 100; radius: 16; color: modelData.color
                        scale: 1; Behavior on scale { NumberAnimation { duration: 200 } }
                        MouseArea { anchors.fill: parent; onClicked: checkInput(index) }
                    }
                }
            }
            Text {
                text: isPlaying ? "Смотрите..." : "Повторите последовательность"
                color: "#8a9b95"; font.pixelSize: 12
                anchors.bottom: parent.bottom; anchors.bottomMargin: 20; anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}