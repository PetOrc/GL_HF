#include "alarmmanager.h"
#include "storagemanager.h"
#include <QDebug>
#include <QJsonObject>

AlarmManager::AlarmManager(QObject *parent)
    : QObject(parent)
    , m_checkTimer(nullptr)
    , m_isRinging(false)
    , m_currentAlarmIndex(-1)
    , m_nextId(0)
{
    m_checkTimer = new QTimer(this);
    m_checkTimer->setInterval(1000);
    connect(m_checkTimer, &QTimer::timeout, this, &AlarmManager::checkAlarms);
}

AlarmManager::~AlarmManager()
{
    if (m_checkTimer) m_checkTimer->stop();
    qDeleteAll(m_alarms);
    m_alarms.clear();
}

int AlarmManager::count() const { return m_alarms.size(); }
bool AlarmManager::isRinging() const { return m_isRinging; }

AlarmData* AlarmManager::get(int index) const
{
    if (index < 0 || index >= m_alarms.size()) return nullptr;
    return m_alarms.at(index);
}

void AlarmManager::addAlarm()
{
    AlarmData *alarm = new AlarmData(this);
    alarm->setId(m_nextId++);
    QDateTime now = QDateTime::currentDateTime();
    QTime time = now.time().addSecs(60);
    if (time.hour() >= 24) time = QTime(0, time.minute());
    alarm->setTime(time);
    alarm->setMelodyUrl("qrc:/sounds/default_alarm.mp3");
    m_alarms.append(alarm);
    emit countChanged();
}

void AlarmManager::addAlarm(AlarmData *alarm)
{
    if (!alarm) return;
    if (alarm->id() >= m_nextId) m_nextId = alarm->id() + 1;
    m_alarms.append(alarm);
    alarm->setParent(this);
    emit countChanged();
}

void AlarmManager::removeAlarm(int index)
{
    if (index < 0 || index >= m_alarms.size()) return;
    delete m_alarms.takeAt(index);
    emit countChanged();
}

void AlarmManager::updateAlarm(int index, const QJsonObject &data)
{
    if (index < 0 || index >= m_alarms.size()) return;
    AlarmData *alarm = m_alarms.at(index);
    if (data.contains("time")) alarm->setTime(QTime::fromString(data["time"].toString(), "hh:mm"));
    if (data.contains("enabled")) alarm->setEnabled(data["enabled"].toBool());
    if (data.contains("repeatDays")) alarm->setRepeatDays(data["repeatDays"].toString());
    if (data.contains("puzzleType")) alarm->setPuzzleType(data["puzzleType"].toString());
    if (data.contains("melodyUrl")) alarm->setMelodyUrl(data["melodyUrl"].toString());
    if (data.contains("vibrationPattern")) alarm->setVibrationPattern(data["vibrationPattern"].toString());
    if (data.contains("duration")) alarm->setDuration(data["duration"].toInt());
    if (data.contains("volume")) alarm->setVolume(data["volume"].toInt());
    emit dataChanged(index);
}

void AlarmManager::setEnabled(int index, bool enabled)
{
    if (index < 0 || index >= m_alarms.size()) return;
    m_alarms.at(index)->setEnabled(enabled);
    emit dataChanged(index);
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
    if (m_isRinging) return;

    static QString lastDate = "";
    QString todayDate = QDateTime::currentDateTime().toString("yyyy-MM-dd");
    if (lastDate != todayDate) {
        m_lastTriggeredKey = "";
        lastDate = todayDate;
    }

    QString currentTimeStr = QDateTime::currentDateTime().time().toString("hh:mm");

    for (int i = 0; i < m_alarms.size(); ++i) {
        AlarmData *alarm = m_alarms.at(i);
        if (!alarm->enabled()) continue;
        if (alarm->time().toString("hh:mm") != currentTimeStr) continue;

        QString triggerKey = todayDate + "_" + QString::number(i);
        if (m_lastTriggeredKey == triggerKey) continue;

        qDebug() << "ALARM TRIGGERED!" << alarm->time().toString("hh:mm");
        m_currentAlarmIndex = i;
        m_lastTriggeredKey = triggerKey;
        m_isRinging = true;
        emit isRingingChanged();
        emit alarmTriggered(i, alarm->time().toString("hh:mm"), alarm->puzzleType());
        break;
    }
}

void AlarmManager::stopRinging()
{
    m_isRinging = false;
    m_currentAlarmIndex = -1;
    emit isRingingChanged();
    emit alarmStopped();
}

void AlarmManager::snooze(int minutes)
{
    if (!m_isRinging) return;
    stopRinging();
    m_lastTriggeredKey = "";
    qDebug() << "Snooze for" << minutes << "minutes";
}