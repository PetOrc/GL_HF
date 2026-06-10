#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QStandardPaths>
#include <QDir>

#include "alarmmanager.h"
#include "alarmmodel.h"
#include "storagemanager.h"
#include "melodymodel.h"
#include "playlistmanager.h"
#include "thememanager.h"
#include "alarm_scheduler.h"

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);
    app.setOrganizationName("Alarmer");
    app.setApplicationName("Alarmer1");

    QQmlApplicationEngine engine;

    AlarmManager *alarmManager = new AlarmManager(&app);
    AlarmModel *alarmModel = new AlarmModel(&app);
    alarmModel->setAlarmManager(alarmManager);

    StorageManager *storageManager = new StorageManager(&app);
    MelodyModel *melodyModel = new MelodyModel(&app);
    PlaylistManager *playlistManager = new PlaylistManager(&app);
    ThemeManager *themeManager = new ThemeManager(&app);
    AlarmScheduler *alarmScheduler = AlarmScheduler::instance();

    QMediaPlayer *previewPlayer = new QMediaPlayer(&app);
    QAudioOutput *previewOutput = new QAudioOutput(&app);
    previewPlayer->setAudioOutput(previewOutput);
    previewOutput->setVolume(0.5);

    // Регистрируем модели как контекстные свойства
    engine.rootContext()->setContextProperty("alarmManager", alarmManager);
    engine.rootContext()->setContextProperty("alarmModel", alarmModel);
    engine.rootContext()->setContextProperty("storageManager", storageManager);
    engine.rootContext()->setContextProperty("melodyModel", melodyModel);
    engine.rootContext()->setContextProperty("playlistManager", playlistManager);
    engine.rootContext()->setContextProperty("themeManager", themeManager);
    engine.rootContext()->setContextProperty("alarmScheduler", alarmScheduler);
    engine.rootContext()->setContextProperty("previewPlayer", previewPlayer);

    // Загружаем сохранённые будильники
    storageManager->loadAlarms(alarmModel);

    // Запускаем шедулер
    alarmScheduler->rescheduleAll(alarmManager->getAllAlarms());

    engine.loadFromModule("alarmer1", "Main");

    return QGuiApplication::exec();
}