#include "alarmmanager.h"
#include <QDebug>
#include <QUrl>

AlarmManager::AlarmManager(QObject *parent)
    : QObject(parent)
    , m_checkTimer(nullptr)
    , m_model(nullptr)
    , m_player(nullptr)
    , m_audioOutput(nullptr)
    , m_isRinging(false)
    , m_currentAlarmIndex(-1)
{
    setupPlayer();

    m_checkTimer = new QTimer(this);
    m_checkTimer->setInterval(1000);
    connect(m_checkTimer, &QTimer::timeout, this, &AlarmManager::checkAlarms);
}

AlarmManager::~AlarmManager()
{
    if (m_checkTimer) {
        m_checkTimer->stop();
    }
    if (m_player) {
        m_player->stop();
    }
}

bool AlarmManager::isRinging() const
{
    return m_isRinging;
}

AlarmModel* AlarmManager::model() const
{
    return m_model;
}

void AlarmManager::setModel(AlarmModel *model)
{
    if (m_model != model) {
        m_model = model;
        emit modelChanged();
    }
}

void AlarmManager::start()
{
    if (m_checkTimer && !m_checkTimer->isActive()) {
        m_checkTimer->start();
        qDebug() << "AlarmManager started";
    }
}

void AlarmManager::stop()
{
    if (m_checkTimer) {
        m_checkTimer->stop();
    }
    stopRinging();
    qDebug() << "AlarmManager stopped";
}

void AlarmManager::checkAlarms()
{
    if (!m_model || m_isRinging) return;

    QDateTime now = QDateTime::currentDateTime();
    QTime currentTime = now.time();
    QString currentTimeStr = currentTime.toString("hh:mm");

    int count = m_model->rowCount();

    for (int i = 0; i < count; ++i) {
        QString alarmTime = m_model->get(i, "timeString").toString();
        bool enabled = m_model->get(i, "enabled").toBool();

        if (enabled && alarmTime == currentTimeStr) {
            qDebug() << "ALARM TRIGGERED!" << alarmTime;

            m_currentAlarmIndex = i;
            // ИСПРАВЛЕНО: используем melodyUrl, а не melodyId
            QString melodyUrl = m_model->get(i, "melodyUrl").toString();
            QString puzzleType = m_model->get(i, "puzzleType").toString();

            if (m_player) {
                // ИСПРАВЛЕНО: правильный формат URL
                QString url = melodyUrl;
                if (url.isEmpty() || url == "default") {
                    url = "qrc:/sounds/default_alarm.mp3";
                }
                // Добавляем qrc:/ если нужно
                if (!url.startsWith("qrc:/") && !url.startsWith("file:/")) {
                    url = "qrc:/sounds/" + url;
                }
                qDebug() << "Playing sound:" << url;
                m_player->setSource(QUrl(url));
                m_player->play();
            }

            m_isRinging = true;
            emit isRingingChanged();
            emit alarmTriggered(i, alarmTime, puzzleType);
            break;
        }
    }
}

void AlarmManager::stopRinging()
{
    if (m_player) {
        m_player->stop();
    }

    m_isRinging = false;
    m_currentAlarmIndex = -1;
    m_currentMelodyUrl.clear();

    emit isRingingChanged();
    emit alarmStopped();

    qDebug() << "Alarm ringing stopped";
}

void AlarmManager::snooze(int minutes)
{
    if (!m_isRinging) return;

    stopRinging();

    // Откладываем будильник на указанное количество минут
    if (m_currentAlarmIndex >= 0 && m_model) {
        QDateTime newTime = QDateTime::currentDateTime().addSecs(minutes * 60);
        // Временно отключаем будильник и включаем через minutes минут
        // Для простоты пока просто останавливаем
        qDebug() << "Snooze for" << minutes << "minutes";
    }
}

void AlarmManager::setupPlayer()
{
    m_player = new QMediaPlayer(this);
    m_audioOutput = new QAudioOutput(this);
    m_player->setAudioOutput(m_audioOutput);
    m_audioOutput->setVolume(0.7);

    connect(m_player, &QMediaPlayer::errorOccurred, [](QMediaPlayer::Error error, const QString &errorString) {
        qDebug() << "MediaPlayer error:" << error << errorString;
    });
}