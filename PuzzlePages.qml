import QtQuick
import QtQuick.Controls

Rectangle {
    id: root
    color: "#0a1a14"

    property var params: ({})
    property string currentType: params.currentType || "slide"
    signal openPage(string page, var params)
    signal closePage()

    property bool puzzleComplete: false

    NavigationBar {
        title: getPuzzleTitle(currentType)
        onBackClicked: root.closePage()
    }

    Loader {
        id: puzzleLoader
        anchors.fill: parent
        anchors.topMargin: 60
        sourceComponent: getPuzzleComponent(currentType)
    }

    function getPuzzleTitle(type) {
        var titles = {
            "slide": "Проведите кнопку",
            "pincode": "Введите пин-код",
            "math": "Решите примеры",
            "color": "Найдите цвет",
            "memory": "Повторите последовательность"
        }
        return titles[type] || "Головоломка"
    }

    function getPuzzleComponent(type) {
        switch(type) {
            case "slide": return slidePuzzle
            case "pincode": return pincodePuzzle
            case "math": return mathPuzzle
            case "color": return colorPuzzle
            case "memory": return memoryPuzzle
            default: return slidePuzzle
        }
    }

    Component {
        id: slidePuzzle
        Rectangle {
            color: "#0a1a14"

            Rectangle {
                width: parent.width - 80
                height: 70
                radius: 35
                color: "#2a3a34"
                anchors.centerIn: parent

                Rectangle {
                    id: sliderThumb
                    width: 60
                    height: 60
                    radius: 30
                    color: "#5a9b7f"
                    x: dragArea.dragX
                    y: 5

                    Text {
                        text: "→"
                        color: "white"
                        font.pixelSize: 32
                        anchors.centerIn: parent
                    }

                    DragHandler {
                        id: dragArea
                        xAxis.minimum: 0
                        xAxis.maximum: parent.parent.width - 80 - 60
                        onActiveChanged: {
                            if (!active && xAxis.minimum >= parent.parent.width - 80 - 60 - 10) {
                                puzzleComplete = true
                                root.closePage()
                            } else if (!active) {
                                sliderThumb.x = 0
                            }
                        }
                    }
                }

                Text {
                    text: "Проведите, чтобы выключить"
                    color: "#8a9b95"
                    anchors.centerIn: parent
                    font.pixelSize: 16
                }
            }
        }
    }

    Component {
        id: pincodePuzzle
        Rectangle {
            color: "#0a1a14"

            property string correctCode: Math.floor(1000 + Math.random() * 9000).toString()
            property string enteredCode: ""

            Column {
                anchors.centerIn: parent
                spacing: 32

                Text {
                    text: "Код: " + correctCode
                    color: "#5a9b7f"
                    font.pixelSize: 28
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Row {
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 16

                    Repeater {
                        model: 4
                        Rectangle {
                            width: 50
                            height: 50
                            radius: 8
                            color: "#1a2a24"
                            border.color: "#5a9b7f"
                            border.width: 2

                            Text {
                                text: enteredCode.length > index ? enteredCode[index] : ""
                                color: "white"
                                font.pixelSize: 24
                                anchors.centerIn: parent
                            }
                        }
                    }
                }

                Grid {
                    columns: 3
                    spacing: 16
                    anchors.horizontalCenter: parent.horizontalCenter

                    Repeater {
                        model: ["1","2","3","4","5","6","7","8","9","", "0", "⌫"]
                        Rectangle {
                            width: 70
                            height: 70
                            radius: 35
                            color: "#2a3a34"

                            Text {
                                text: modelData
                                color: "white"
                                font.pixelSize: 28
                                anchors.centerIn: parent
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === "⌫") {
                                        enteredCode = enteredCode.slice(0, -1)
                                    } else if (modelData !== "" && enteredCode.length < 4) {
                                        enteredCode += modelData
                                        if (enteredCode.length === 4) {
                                            if (enteredCode === correctCode) {
                                                root.closePage()
                                            } else {
                                                enteredCode = ""
                                            }
                                        }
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
            color: "#0a1a14"

            property int correctAnswers: 0
            property var currentProblem: generateProblem()

            function generateProblem() {
                var operations = ["+", "-", "*"]
                var op = operations[Math.floor(Math.random() * 3)]
                var a, b, answer

                if (op === "+") {
                    a = Math.floor(Math.random() * 50) + 1
                    b = Math.floor(Math.random() * 50) + 1
                    answer = a + b
                } else if (op === "-") {
                    a = Math.floor(Math.random() * 50) + 30
                    b = Math.floor(Math.random() * a)
                    answer = a - b
                } else {
                    a = Math.floor(Math.random() * 10) + 1
                    b = Math.floor(Math.random() * 10) + 1
                    answer = a * b
                }

                return { text: a + " " + op + " " + b + " = ?", answer: answer }
            }

            Column {
                anchors.centerIn: parent
                spacing: 40

                Text {
                    text: "Решите: " + currentProblem.text
                    color: "white"
                    font.pixelSize: 32
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "Правильных ответов: " + correctAnswers + "/3"
                    color: "#5a9b7f"
                    font.pixelSize: 18
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Grid {
                    columns: 2
                    spacing: 16
                    anchors.horizontalCenter: parent.horizontalCenter

                    Repeater {
                        model: [currentProblem.answer - 1, currentProblem.answer,
                               currentProblem.answer + 1, currentProblem.answer + 2]
                        Rectangle {
                            width: 100
                            height: 60
                            radius: 12
                            color: "#2a3a34"

                            Text {
                                text: modelData
                                color: "white"
                                font.pixelSize: 24
                                anchors.centerIn: parent
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData === currentProblem.answer) {
                                        correctAnswers++
                                        if (correctAnswers >= 3) {
                                            root.closePage()
                                        } else {
                                            currentProblem = generateProblem()
                                        }
                                    } else {
                                        correctAnswers = 0
                                        currentProblem = generateProblem()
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
        id: colorPuzzle
        Rectangle {
            color: "#0a1a14"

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
                anchors.centerIn: parent
                spacing: 30

                Text {
                    text: "Нажмите на " + targetColor
                    color: "#5a9b7f"
                    font.pixelSize: 28
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Grid {
                    columns: 3
                    spacing: 20
                    anchors.horizontalCenter: parent.horizontalCenter

                    Repeater {
                        model: shuffledColors
                        Rectangle {
                            width: 80
                            height: 80
                            radius: 12
                            color: modelData.color

                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    if (modelData.name === targetColor) {
                                        completed++
                                        if (completed >= 3) {
                                            root.closePage()
                                        } else {
                                            reset()
                                        }
                                    } else {
                                        reset()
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
        id: memoryPuzzle
        Rectangle {
            color: "#0a1a14"

            property var sequence: []
            property var userInput: []
            property bool isPlaying: false
            property int currentIndex: 0

            property var colors: [
                { name: "Красный", color: "#ff4444", x: 50, y: 100 },
                { name: "Синий", color: "#4444ff", x: 200, y: 100 },
                { name: "Зелёный", color: "#44ff44", x: 50, y: 230 },
                { name: "Жёлтый", color: "#ffff44", x: 200, y: 230 }
            ]

            function generateSequence() {
                sequence = []
                for (var i = 0; i < 5; i++) {
                    sequence.push(Math.floor(Math.random() * 4))
                }
                userInput = []
                currentIndex = 0
                playSequence()
            }

            function playSequence() {
                isPlaying = true
                var idx = 0

                var timer = Qt.createQmlObject('import QtQuick; Timer { interval: 1000; repeat: true }', parent)
                timer.triggered.connect(function() {
                    if (idx >= sequence.length) {
                        timer.stop()
                        timer.destroy()
                        isPlaying = false
                        return
                    }
                    highlightColor(sequence[idx])
                    idx++
                })
                timer.start()
            }

            function highlightColor(index) {
                var rect = colorRects.itemAt(index)
                if (rect) {
                    rect.scale = 1.2
                    var timer = Qt.createQmlObject('import QtQuick; Timer { interval: 300 }', parent)
                    timer.triggered.connect(function() {
                        rect.scale = 1
                        timer.destroy()
                    })
                    timer.start()
                }
            }

            function checkInput(index) {
                if (isPlaying) return

                highlightColor(index)

                if (index === sequence[userInput.length]) {
                    userInput.push(index)
                    if (userInput.length === sequence.length) {
                        root.closePage()
                    }
                } else {
                    userInput = []
                    currentIndex = 0
                    playSequence()
                }
            }

            Component.onCompleted: generateSequence()

            Grid {
                columns: 2
                spacing: 20
                anchors.centerIn: parent

                Repeater {
                    id: colorRects
                    model: colors
                    Rectangle {
                        width: 120
                        height: 120
                        radius: 16
                        color: modelData.color
                        scale: 1
                        Behavior on scale { NumberAnimation { duration: 200 } }

                        MouseArea {
                            anchors.fill: parent
                            onClicked: checkInput(index)
                        }
                    }
                }
            }

            Text {
                text: isPlaying ? "Смотрите..." : "Повторите последовательность"
                color: "#8a9b95"
                font.pixelSize: 16
                anchors.bottom: parent.bottom
                anchors.bottomMargin: 100
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}