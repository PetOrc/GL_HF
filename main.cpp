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

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);
    app.setOrganizationName("Alarmer");
    app.setApplicationName("Alarmer1");

    QQmlApplicationEngine engine;

    // Создаём плеер для звука
    QMediaPlayer *player = new QMediaPlayer(&app);
    QAudioOutput *audioOutput = new QAudioOutput(&app);
    player->setAudioOutput(audioOutput);
    audioOutput->setVolume(0.7);

    // Создаём дополнительный плеер для предпрослушивания
    QMediaPlayer *previewPlayer = new QMediaPlayer(&app);
    QAudioOutput *previewOutput = new QAudioOutput(&app);
    previewPlayer->setAudioOutput(previewOutput);
    previewOutput->setVolume(0.5);

    // Путь к пользовательским мелодиям
    QString melodiesPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation) + "/AlarmerMelodies";
    QDir().mkpath(melodiesPath);

    // Регистрируем типы для QML
    engine.rootContext()->setContextProperty("appPlayer", player);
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