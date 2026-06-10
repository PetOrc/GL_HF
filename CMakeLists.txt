cmake_minimum_required(VERSION 3.16)

project(alarmer1 VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(QT_QML_GENERATE_QMLLS_INI ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Multimedia QuickControls2 Core)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appalarmer1
    main.cpp
    alarmdata.cpp
    alarmmodel.cpp
    storagemanager.cpp
    alarmmanager.cpp
    melodymodel.cpp
)

qt_add_qml_module(appalarmer1
    URI alarmer1
    QML_FILES
        Main.qml
        AlarmItem.qml
        AlarmRingDialog.qml
        CustomSwitch.qml
        CustomButton.qml
        TimeDisplay.qml
        NextAlarmInfo.qml
        NavigationBar.qml
        SettingRow.qml
        SettingRowWithSwitch.qml
        AlarmListPage.qml
        AlarmEditPage.qml
        PuzzlePages.qml
        MelodyPickerPage.qml
        PlaylistEditPage.qml
        VibrationPickerPage.qml
        DurationPickerPage.qml
        MelodyModel.qml
        VibrationModel.qml
        MelodyItem.qml
        PlaylistItem.qml
        PuzzleSelectionScreen.qml
        SettingsScreen.qml
        RepeatDaysPicker.qml
    SOURCES
        alarmdata.h
        alarmmanager.h
        alarmmodel.h
        melodymodel.h
        storagemanager.h
        SOURCES alarm_scheduler.h
        SOURCES alarm_scheduler.cpp
        RESOURCES AlarmHelper.java
        SOURCES ThemeManager.h
        SOURCES PlaylistManager.h
        SOURCES playlistmanager.cpp
        SOURCES thememanager.cpp
)

qt_add_resources(appalarmer1 "sounds"
    FILES
        sounds/alarm.mp3
        sounds/default_alarm.mp3
)

set_target_properties(appalarmer1 PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appalarmer1
    PRIVATE Qt6::Quick
    PRIVATE Qt6::Multimedia
    PRIVATE Qt6::QuickControls2
    PRIVATE Qt6::Core
)

install(TARGETS appalarmer1
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)