#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QTimer>
#include <QDateTime>
#include <QDebug>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QUrl>

int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    // Создаём плеер для звука
    QMediaPlayer *player = new QMediaPlayer(&app);
    QAudioOutput *audioOutput = new QAudioOutput(&app);
    player->setAudioOutput(audioOutput);
    audioOutput->setVolume(0.7);

    // Загружаем звук из ресурсов
    QUrl soundUrl("qrc:/sounds/alarm.mp3");
    player->setSource(soundUrl);
    player->setLoops(QMediaPlayer::Infinite);

    // Проверка загрузки
    if (player->error() != QMediaPlayer::NoError) {
        qDebug() << "Ошибка загрузки звука:" << player->errorString();
    } else {
        qDebug() << "Звук загружен успешно!";
    }

    // Таймер проверки будильников (каждую секунду)
    QTimer *checkTimer = new QTimer(&app);
    checkTimer->setInterval(1000);
    QObject::connect(checkTimer, &QTimer::timeout, [&engine, player]() {
        QObject *rootObject = engine.rootObjects().first();
        if (rootObject) {
            QMetaObject::invokeMethod(rootObject, "checkAlarms",
                                      Q_ARG(QVariant, QVariant::fromValue(player)));
        }
    });
    checkTimer->start();

    engine.loadFromModule("alarmer1", "Main");

    return QGuiApplication::exec();
}