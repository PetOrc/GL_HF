#ifndef ALARMMANAGER_H
#define ALARMMANAGER_H

#include <QObject>
#include <QTimer>
#include <QDateTime>
#include <QList>
#include "alarmdata.h"

class AlarmManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int count READ count NOTIFY countChanged)
    Q_PROPERTY(bool isRinging READ isRinging NOTIFY isRingingChanged)

public:
    explicit AlarmManager(QObject *parent = nullptr);
    ~AlarmManager();

    int count() const;
    bool isRinging() const;

    Q_INVOKABLE AlarmData* get(int index) const;
    Q_INVOKABLE void addAlarm();
    Q_INVOKABLE void removeAlarm(int index);
    Q_INVOKABLE void updateAlarm(int index, const QJsonObject &data);
    Q_INVOKABLE void setEnabled(int index, bool enabled);

    QList<AlarmData*> getAllAlarms() const { return m_alarms; }
    void addAlarm(AlarmData *alarm);

public slots:
    void start();
    void stop();
    void checkAlarms();
    void stopRinging();
    void snooze(int minutes = 5);

signals:
    void countChanged();
    void isRingingChanged();
    void alarmTriggered(int index, const QString &time, const QString &puzzleType);
    void alarmStopped();
    void dataChanged(int index);

private:
    QList<AlarmData*> m_alarms;
    QTimer *m_checkTimer;
    bool m_isRinging;
    int m_currentAlarmIndex;
    QString m_lastTriggeredKey;
    int m_nextId;
};

#endif