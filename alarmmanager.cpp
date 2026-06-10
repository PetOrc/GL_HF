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
    , m_hasTriggeredToday(false)
    , m_lastTriggeredTime("")
{
    setupPlayer();
    m_checkTimer = new QTimer(this);
    m_checkTimer->setInterval(1000);
    connect(m_checkTimer, &QTimer::timeout, this, &AlarmManager::checkAlarms);
}

AlarmManager::~AlarmManager()
{
    if (m_checkTimer) m_checkTimer->stop();
    if (m_player) m_player->stop();
}

bool AlarmManager::isRinging() const { return m_isRinging; }
AlarmModel* AlarmManager::model() const { return m_model; }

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
    if (m_checkTimer) m_checkTimer->stop();
    stopRinging();
}

void AlarmManager::checkAlarms()
{
    static QString lastDate = "";
    QString todayDate = QDateTime::currentDateTime().toString("yyyy-MM-dd");
    if (lastDate != todayDate) {
        m_lastTriggeredTime = "";
        lastDate = todayDate;
    }

    if (!m_model || m_isRinging) return;

    QDateTime now = QDateTime::currentDateTime();
    QString currentTimeStr = now.time().toString("hh:mm");
    int count = m_model->rowCount();

    for (int i = 0; i < count; ++i) {
        QString alarmTime = m_model->get(i, "timeString").toString();
        bool enabled = m_model->get(i, "enabled").toBool();

        if (enabled && alarmTime == currentTimeStr) {
            QString triggerKey = todayDate + "_" + QString::number(i);
            if (m_lastTriggeredTime == triggerKey) continue;

            qDebug() << "ALARM TRIGGERED!" << alarmTime;

            m_currentAlarmIndex = i;
            m_currentMelodyUrl = m_model->get(i, "melodyUrl").toString();
            QString puzzleType = m_model->get(i, "puzzleType").toString();

            if (m_player) {
                QString url = m_currentMelodyUrl.isEmpty() ? "qrc:/sounds/default_alarm.mp3" : m_currentMelodyUrl;
                m_player->setSource(QUrl(url));
                m_player->play();
            }

            m_isRinging = true;
            m_lastTriggeredTime = triggerKey;
            emit isRingingChanged();
            emit alarmTriggered(i, alarmTime, puzzleType);
            break;
        }
    }
}

void AlarmManager::stopRinging()
{
    if (m_player) m_player->stop();
    m_isRinging = false;
    m_currentAlarmIndex = -1;
    m_currentMelodyUrl.clear();
    emit isRingingChanged();
    emit alarmStopped();
}

void AlarmManager::snooze(int minutes)
{
    if (!m_isRinging) return;
    stopRinging();
    if (m_currentAlarmIndex >= 0 && m_model) {
        m_lastTriggeredTime = "";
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