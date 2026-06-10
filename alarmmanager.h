#ifndef ALARMMANAGER_H
#define ALARMMANAGER_H

#include <QObject>
#include <QTimer>
#include <QDateTime>
#include <QMediaPlayer>
#include <QAudioOutput>
#include "alarmmodel.h"

class AlarmManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool isRinging READ isRinging NOTIFY isRingingChanged)
    Q_PROPERTY(AlarmModel* model READ model WRITE setModel NOTIFY modelChanged)

public:
    explicit AlarmManager(QObject *parent = nullptr);
    ~AlarmManager();  // ДОБАВИТЬ ЭТУ СТРОКУ

    bool isRinging() const;
    AlarmModel* model() const;
    void setModel(AlarmModel *model);

public slots:
    void start();
    void stop();
    void checkAlarms();
    void stopRinging();
    void snooze(int minutes = 5);

signals:
    void isRingingChanged();
    void modelChanged();
    void alarmTriggered(int index, const QString &time, const QString &puzzleType);
    void alarmStopped();

private:
    void setupPlayer();

    QTimer *m_checkTimer;
    AlarmModel *m_model;

    QMediaPlayer *m_player;
    QAudioOutput *m_audioOutput;

    bool m_isRinging;
    int m_currentAlarmIndex;
    QString m_currentMelodyUrl;

    QDateTime m_nextCheckTime;

    bool m_hasTriggeredToday;
    QString m_lastTriggeredTime;
};

#endif // ALARMMANAGER_H