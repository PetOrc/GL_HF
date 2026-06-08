#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QTimer>
#include <QDateTime>
#include <QDebug>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QUrl>
#include <QStandardPaths>
#include <QDir>

#include "alarmmodel.h"
#include "storagemanager.h"
#include "alarmmanager.h"

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);
    app.setOrganizationName("Alarmer");
    app.setApplicationName("Alarmer1");

    QQmlApplicationEngine engine;

    // Регистрируем C++ модели для QML
    qmlRegisterType<AlarmModel>("alarmer1", 1, 0, "AlarmModel");
    qmlRegisterType<StorageManager>("alarmer1", 1, 0, "StorageManager");
    qmlRegisterType<AlarmManager>("alarmer1", 1, 0, "AlarmManager");

    // Создаём менеджеры
    StorageManager *storageManager = new StorageManager(&app);
    AlarmManager *alarmManager = new AlarmManager(&app);

    // Создаём плеер для предпрослушивания
    QMediaPlayer *previewPlayer = new QMediaPlayer(&app);
    QAudioOutput *previewOutput = new QAudioOutput(&app);
    previewPlayer->setAudioOutput(previewOutput);
    previewOutput->setVolume(0.5);

    // Путь к пользовательским мелодиям
    QString melodiesPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation) + "/AlarmerMelodies";
    QDir().mkpath(melodiesPath);

    // Регистрируем типы для QML
    engine.rootContext()->setContextProperty("storageManager", storageManager);
    engine.rootContext()->setContextProperty("alarmManager", alarmManager);
    engine.rootContext()->setContextProperty("previewPlayer", previewPlayer);
    engine.rootContext()->setContextProperty("melodiesPath", melodiesPath);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    engine.loadFromModule("alarmer1", "Main");

    return QGuiApplication::exec();
}