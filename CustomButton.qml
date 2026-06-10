import QtQuick

Item {
    id: root
    width: 56
    height: 56

    property string iconType: "add" // add, settings, back, play, pause, delete
    property color buttonColor: "#3d6b57"
    property color pressedColor: "#2d5b47"
    signal clicked()

    Rectangle {
        id: bg
        width: parent.width
        height: parent.height
        radius: width / 2
        color: mouseArea.pressed ? root.pressedColor : root.buttonColor

        // Иконка
        Canvas {
            id: iconCanvas
            anchors.centerIn: parent
            width: 28
            height: 28
            onPaint: drawIcon()

            function drawIcon() {
                var ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)
                ctx.strokeStyle = "#ffffff"
                ctx.fillStyle = "#ffffff"
                ctx.lineWidth = 2
                ctx.lineCap = "round"

                switch(root.iconType) {
                case "add":
                    ctx.beginPath()
                    ctx.moveTo(width/2, 4)
                    ctx.lineTo(width/2, width-4)
                    ctx.moveTo(4, height/2)
                    ctx.lineTo(width-4, height/2)
                    ctx.stroke()
                    break
                case "settings":
                    ctx.beginPath()
                    ctx.arc(width/2, height/2, 8, 0, Math.PI * 2)
                    ctx.stroke()
                    for(var i = 0; i < 8; i++) {
                        var angle = i * Math.PI * 2 / 8
                        var x = width/2 + 12 * Math.cos(angle)
                        var y = height/2 + 12 * Math.sin(angle)
                        ctx.beginPath()
                        ctx.arc(x, y, 3, 0, Math.PI * 2)
                        ctx.fill()
                    }
                    break
                case "back":
                    ctx.beginPath()
                    ctx.moveTo(8, height/2)
                    ctx.lineTo(width-8, height/2)
                    ctx.moveTo(12, 10)
                    ctx.lineTo(8, height/2)
                    ctx.lineTo(12, height-10)
                    ctx.stroke()
                    break
                case "play":
                    ctx.beginPath()
                    ctx.moveTo(10, 8)
                    ctx.lineTo(22, height/2)
                    ctx.lineTo(10, height-8)
                    ctx.fill()
                    break
                case "pause":
                    ctx.fillRect(9, 8, 4, height-16)
                    ctx.fillRect(17, 8, 4, height-16)
                    break
                case "delete":
                    ctx.beginPath()
                    ctx.moveTo(8, 8)
                    ctx.lineTo(width-8, height-8)
                    ctx.moveTo(width-8, 8)
                    ctx.lineTo(8, height-8)
                    ctx.stroke()
                    break
                case "tomorrow":
                    ctx.beginPath()
                    ctx.moveTo(width/2, 4)
                    ctx.lineTo(width/2, height-4)
                    ctx.moveTo(4, height/2)
                    ctx.lineTo(width-4, height/2)
                    ctx.stroke()
                    ctx.beginPath()
                    ctx.moveTo(width-8, height/2)
                    ctx.lineTo(width-4, height/2-4)
                    ctx.moveTo(width-8, height/2)
                    ctx.lineTo(width-4, height/2+4)
                    ctx.stroke()
                    break
                }
            }
        }

        Behavior on color {
            ColorAnimation { duration: 100 }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        onClicked: root.clicked()
    }
}