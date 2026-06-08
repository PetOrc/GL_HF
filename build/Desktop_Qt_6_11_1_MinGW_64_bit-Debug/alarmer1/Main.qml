import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material
import QtMultimedia
import alarmer1

Window {
    id: root
    width: 400
    height: 600
    visible: true
    title: "Будильник"
    color: "#0a1a14"

    property var alarmPlayer: appPlayer
    property string currentPage: "list"
    property var currentPageParams: ({})
    property var stackDepth: []

    function pushPage(page, params) {
        stackDepth.push({page: currentPage, params: currentPageParams})
        currentPage = page
        currentPageParams = params || {}
        var component = getPageComponent(page)
        if (component) pageLoader.sourceComponent = component
    }

    function popPage() {
        if (stackDepth.length > 0) {
            var prev = stackDepth.pop()
            currentPage = prev.page
            currentPageParams = prev.params
            var component = getPageComponent(currentPage)
            if (component) pageLoader.sourceComponent = component
        }
    }

    function getPageComponent(page) {
        var components = {
            "list": alarmListPage,
            "edit": alarmEditPage,
            "puzzle": puzzlePages,
            "melody": melodyPickerPage,
            "playlist": playlistEditPage,
            "vibration": vibrationPickerPage,
            "duration": durationPickerPage,
            "settings": settingsPage
        }
        return components[page] || alarmListPage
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

    Component {
        id: puzzleSelectionPage
        PuzzleSelectionScreen { width: root.width; height: root.height }
    }

    Component {
        id: settingsPage
        SettingsScreen { width: root.width; height: root.height }
    }

    Loader {
        id: pageLoader
        anchors.fill: parent
        sourceComponent: alarmListPage
        onLoaded: {
            if (pageLoader.item) {
                if (pageLoader.item.openPage) pageLoader.item.openPage.connect(pushPage)
                if (pageLoader.item.closePage) pageLoader.item.closePage.connect(popPage)
                if (pageLoader.item.params !== undefined) pageLoader.item.params = currentPageParams
            }
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: checkAlarms()
    }

    function checkAlarms() {
        var now = new Date()
        var currentTime = String(now.getHours()).padStart(2, '0') + ":" + String(now.getMinutes()).padStart(2, '0')

        if (!pageLoader.item || !pageLoader.item.alarmModel) return

        var model = pageLoader.item.alarmModel
        for (var i = 0; i < model.count; i++) {
            var item = model.get(i)
            if (item.enabled && item.time === currentTime) {
                console.log("ALARM!", currentTime)
                if (alarmPlayer) {
                    alarmPlayer.setSource(item.melodyUrl || "qrc:/sounds/default_alarm.mp3")
                    alarmPlayer.play()
                }
                alarmRingDialog.puzzleType = item.puzzleType || "slide"
                alarmRingDialog.open()
                break
            }
        }
    }

    AlarmRingDialog {
        id: alarmRingDialog
        onAccepted: { if (alarmPlayer) alarmPlayer.stop() }
    }
}