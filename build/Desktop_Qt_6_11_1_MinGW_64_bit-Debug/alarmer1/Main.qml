import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material
import alarmer1

Window {
    id: root
    width: 400
    height: 600
    visible: true
    title: "Будильник"
    color: "#0a1a14"
    Material.theme: Material.Dark
    Material.accent: Material.Green

    property var alarmPlayer: null
    property string currentPage: "list"
    property var stackDepth: []

    // Стек навигации
    function pushPage(page, params) {
        stackDepth.push({page: currentPage, params: currentPageParams})
        currentPage = page
        currentPageParams = params || {}
        pageLoader.sourceComponent = getPageComponent(page)
        pageLoader.item.params = currentPageParams
        pageLoader.item.openPage.connect(pushPage)
        pageLoader.item.closePage.connect(popPage)
    }

    function popPage() {
        if (stackDepth.length > 0) {
            var prev = stackDepth.pop()
            currentPage = prev.page
            currentPageParams = prev.params
            pageLoader.sourceComponent = getPageComponent(currentPage)
            pageLoader.item.params = currentPageParams
            pageLoader.item.openPage.connect(pushPage)
            pageLoader.item.closePage.connect(popPage)
        }
    }

    function getPageComponent(page) {
        switch(page) {
            case "list": return alarmListPage
            case "edit": return alarmEditPage
            case "puzzle": return puzzlePages
            case "melody": return melodyPickerPage
            case "playlist": return playlistEditPage
            case "vibration": return vibrationPickerPage
            case "duration": return durationPickerPage
            default: return alarmListPage
        }
    }

    Component {
        id: alarmListPage
        AlarmListPage { width: root.width; height: root.height }
    }

    Component {
        id: alarmEditPage
        AlarmEditPage { width: root.width; height: root.height }
    }

    Component {
        id: puzzlePages
        PuzzlePages { width: root.width; height: root.height }
    }

    Component {
        id: melodyPickerPage
        MelodyPickerPage { width: root.width; height: root.height }
    }

    Component {
        id: playlistEditPage
        PlaylistEditPage { width: root.width; height: root.height }
    }

    Component {
        id: vibrationPickerPage
        VibrationPickerPage { width: root.width; height: root.height }
    }

    Component {
        id: durationPickerPage
        DurationPickerPage { width: root.width; height: root.height }
    }

    Loader {
        id: pageLoader
        anchors.fill: parent
        sourceComponent: alarmListPage
    }

    // Таймер проверки будильников
    Timer {
        id: checkTimer
        interval: 1000
        running: true
        repeat: true
        onTriggered: checkAlarms()
    }

    function checkAlarms() {
        var now = new Date()
        var currentTime = String(now.getHours()).padStart(2, '0') + ":" +
                          String(now.getMinutes()).padStart(2, '0')

        var alarmModel = pageLoader.item.alarmModel
        if (!alarmModel) return

        for (var i = 0; i < alarmModel.count; i++) {
            var item = alarmModel.get(i)
            if (item.enabled && item.time === currentTime) {
                console.log("🔔 ALARM! Time:", currentTime)
                alarmPlayer = appPlayer
                appPlayer.setSource(item.melodyUrl || "qrc:/sounds/default_alarm.mp3")
                appPlayer.play()
                alarmRingDialog.open()
                break
            }
        }
    }

    AlarmRingDialog {
        id: alarmRingDialog
        puzzleType: pageLoader.item ? pageLoader.item.puzzleType : "slide"
        onAccepted: {
            if (alarmPlayer) {
                alarmPlayer.stop()
                alarmPlayer = null
            }
        }
    }
}