#ifndef ALARM_SCHEDULER_H
#define ALARM_SCHEDULER_H

#include <QObject>
#include <QDateTime>
#include "alarmdata.h"

class AlarmScheduler : public QObject
{
    Q_OBJECT

public:
    static AlarmScheduler* instance();

    void scheduleAlarm(const AlarmData &alarm);
    void cancelAlarm(int alarmId);
    void rescheduleAll(const QList<AlarmData*> &alarms);
    void scheduleNextAlarm();

signals:
    void alarmTriggered(int alarmId);

private:
    explicit AlarmScheduler(QObject *parent = nullptr);
    static AlarmScheduler *m_instance;

    QDateTime calculateNextTrigger(const AlarmData &alarm);
    int m_nextAlarmId;
};

#endif