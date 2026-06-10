#ifndef ALARMDATA_H
#define ALARMDATA_H

#include <QObject>
#include <QTime>
#include <QString>
#include <QJsonObject>

class AlarmData : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int id READ id WRITE setId NOTIFY idChanged)
    Q_PROPERTY(QTime time READ time WRITE setTime NOTIFY timeChanged)
    Q_PROPERTY(bool enabled READ enabled WRITE setEnabled NOTIFY enabledChanged)
    Q_PROPERTY(QString repeatDays READ repeatDays WRITE setRepeatDays NOTIFY repeatDaysChanged)
    Q_PROPERTY(QString melodyId READ melodyId WRITE setMelodyId NOTIFY melodyIdChanged)
    Q_PROPERTY(QString melodyUrl READ melodyUrl WRITE setMelodyUrl NOTIFY melodyUrlChanged)
    Q_PROPERTY(QString playlistId READ playlistId WRITE setPlaylistId NOTIFY playlistIdChanged)
    Q_PROPERTY(QString puzzleType READ puzzleType WRITE setPuzzleType NOTIFY puzzleTypeChanged)
    Q_PROPERTY(QString vibrationPattern READ vibrationPattern WRITE setVibrationPattern NOTIFY vibrationPatternChanged)
    Q_PROPERTY(int volume READ volume WRITE setVolume NOTIFY volumeChanged)
    Q_PROPERTY(int duration READ duration WRITE setDuration NOTIFY durationChanged)
    Q_PROPERTY(bool snoozeToday READ snoozeToday WRITE setSnoozeToday NOTIFY snoozeTodayChanged)
    Q_PROPERTY(bool cannotBeStopped READ cannotBeStopped WRITE setCannotBeStopped NOTIFY cannotBeStoppedChanged)

public:
    explicit AlarmData(QObject *parent = nullptr);

    int id() const;
    void setId(int id);

    QTime time() const;
    void setTime(const QTime &time);

    bool enabled() const;
    void setEnabled(bool enabled);

    QString repeatDays() const;
    void setRepeatDays(const QString &repeatDays);

    QString melodyId() const;
    void setMelodyId(const QString &melodyId);

    QString melodyUrl() const;
    void setMelodyUrl(const QString &melodyUrl);

    QString playlistId() const;
    void setPlaylistId(const QString &playlistId);

    QString puzzleType() const;
    void setPuzzleType(const QString &puzzleType);

    QString vibrationPattern() const;
    void setVibrationPattern(const QString &vibrationPattern);

    int volume() const;
    void setVolume(int volume);

    int duration() const;
    void setDuration(int duration);

    bool snoozeToday() const;
    void setSnoozeToday(bool snoozeToday);

    bool cannotBeStopped() const;
    void setCannotBeStopped(bool cannotBeStopped);

    QJsonObject toJson() const;
    void fromJson(const QJsonObject &obj);

signals:
    void idChanged();
    void timeChanged();
    void enabledChanged();
    void repeatDaysChanged();
    void melodyIdChanged();
    void melodyUrlChanged();
    void playlistIdChanged();
    void puzzleTypeChanged();
    void vibrationPatternChanged();
    void volumeChanged();
    void durationChanged();
    void snoozeTodayChanged();
    void cannotBeStoppedChanged();

private:
    int m_id;
    QTime m_time;
    bool m_enabled;
    QString m_repeatDays;
    QString m_melodyId;
    QString m_melodyUrl;
    QString m_playlistId;
    QString m_puzzleType;
    QString m_vibrationPattern;
    int m_volume;
    int m_duration;
    bool m_snoozeToday;
    bool m_cannotBeStopped;
};

#endif