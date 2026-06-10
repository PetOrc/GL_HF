#include "alarm_scheduler.h"
#include <QDebug>
#include <QTimer>

#ifdef Q_OS_ANDROID
#include <QtAndroid>
#include <QAndroidJniObject>
#endif

AlarmScheduler *AlarmScheduler::m_instance = nullptr;

AlarmScheduler* AlarmScheduler::instance()
{
    if (!m_instance) m_instance = new AlarmScheduler();
    return m_instance;
}

AlarmScheduler::AlarmScheduler(QObject *parent)
    : QObject(parent)
    , m_nextAlarmId(0)
{
}

QDateTime AlarmScheduler::calculateNextTrigger(const AlarmData &alarm)
{
    QDateTime now = QDateTime::currentDateTime();
    QDateTime trigger(now.date(), alarm.time());

    if (trigger <= now) trigger = trigger.addDays(1);
    return trigger;
}

void AlarmScheduler::scheduleAlarm(const AlarmData &alarm)
{
    QDateTime now = QDateTime::currentDateTime();
    QDateTime trigger = calculateNextTrigger(alarm);
    qint64 ms = now.msecsTo(trigger);
    if (ms < 0) ms = 0;

    qDebug() << "Schedule alarm" << alarm.id() << "at" << trigger.toString() << "in" << ms << "ms";

#ifdef Q_OS_ANDROID
    QAndroidJniObject::callStaticMethod<void>(
        "org/alarmer/AlarmHelper",
        "scheduleAlarm",
        "(JILjava/lang/String;)V",
        ms,
        alarm.id(),
        QAndroidJniObject::fromString(alarm.puzzleType()).object()
        );
#else
    QTimer::singleShot(ms, [this, alarmId = alarm.id()]() {
        qDebug() << "Alarm triggered!" << alarmId;
        emit alarmTriggered(alarmId);
    });
#endif
}

void AlarmScheduler::cancelAlarm(int alarmId)
{
    qDebug() << "Cancel alarm" << alarmId;
#ifdef Q_OS_ANDROID
    QAndroidJniObject::callStaticMethod<void>(
        "org/alarmer/AlarmHelper",
        "cancelAlarm",
        "(I)V",
        alarmId
        );
#endif
}

void AlarmScheduler::rescheduleAll(const QList<AlarmData*> &alarms)
{
    qDebug() << "Reschedule all alarms, count:" << alarms.size();
    for (AlarmData *alarm : alarms) {
        if (alarm && alarm->enabled()) {
            scheduleAlarm(*alarm);
        }
    }
}

void AlarmScheduler::scheduleNextAlarm()
{
    qDebug() << "Schedule next alarm called";
    // Временно используем таймер на 1 минуту для теста
    QTimer::singleShot(60000, [this]() {
        qDebug() << "Next alarm check";
        emit alarmTriggered(-1);
    });
}