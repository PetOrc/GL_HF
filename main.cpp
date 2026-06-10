#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QStandardPaths>
#include <QDir>

#include "alarmmodel.h"
#include "storagemanager.h"
#include "alarmmanager.h"
#include "melodymodel.h"
#include "playlistmodel.h"

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);
    app.setOrganizationName("Alarmer");
    app.setApplicationName("Alarmer1");

    QQmlApplicationEngine engine;

    qmlRegisterType<AlarmModel>("alarmer1", 1, 0, "AlarmModel");
    qmlRegisterType<StorageManager>("alarmer1", 1, 0, "StorageManager");
    qmlRegisterType<AlarmManager>("alarmer1", 1, 0, "AlarmManager");
    qmlRegisterType<MelodyModel>("alarmer1", 1, 0, "MelodyModel");
    qmlRegisterType<PlaylistModel>("alarmer1", 1, 0, "PlaylistModel");

    StorageManager *storageManager = new StorageManager(&app);
    AlarmManager *alarmManager = new AlarmManager(&app);

    QMediaPlayer *previewPlayer = new QMediaPlayer(&app);
    QAudioOutput *previewOutput = new QAudioOutput(&app);
    previewPlayer->setAudioOutput(previewOutput);
    previewOutput->setVolume(0.5);

    QString melodiesPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation) + "/AlarmerMelodies";
    QDir().mkpath(melodiesPath);

    engine.rootContext()->setContextProperty("storageManager", storageManager);
    engine.rootContext()->setContextProperty("alarmManager", alarmManager);
    engine.rootContext()->setContextProperty("previewPlayer", previewPlayer);
    engine.rootContext()->setContextProperty("melodiesPath", melodiesPath);

    engine.loadFromModule("alarmer1", "Main");

    return QGuiApplication::exec();
}