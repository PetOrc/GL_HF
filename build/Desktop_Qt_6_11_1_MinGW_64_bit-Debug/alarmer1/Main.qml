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
    Material.theme: Material.Dark
    Material.accent: Material.Green

    property string currentPage: "list"
    property var currentPageParams: ({})
    property var stackDepth: []

    Component.onCompleted: {
        if (alarmManager) {
            alarmManager.start()
        }
    }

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
            "puzzleSelect": puzzleSelectionPage,
            "melody": melodyPickerPage,
            "playlist": playlistEditPage,
            "vibration": vibrationPickerPage,
            "duration": durationPickerPage,
            "settings": settingsPage,
            "repeatDays": repeatDaysPickerPage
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
        id: puzzleSelectionPage
        PuzzleSelectionScreen { width: root.width; height: root.height }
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
        id: settingsPage
        SettingsScreen { width: root.width; height: root.height }
    }
    Component {
        id: repeatDaysPickerPage
        RepeatDaysPicker { width: root.width; height: root.height }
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

    AlarmRingDialog {
        id: alarmRingDialog
        onAccepted: {
            if (alarmManager) {
                alarmManager.stopRinging()
            }
        }
        onRejected: {
            if (alarmManager) {
                alarmManager.stopRinging()
            }
        }
        onSnooze: {
            if (alarmManager) {
                alarmManager.snooze(5)
            }
        }
    }

    Connections {
        target: alarmManager
        function onAlarmTriggered(index, time, puzzleType) {
            console.log("Alarm from C++:", time, puzzleType)
            alarmRingDialog.puzzleType = puzzleType
            alarmRingDialog.open()
        }
    }
}