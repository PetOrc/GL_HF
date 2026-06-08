#include "alarmdata.h"

AlarmData::AlarmData(QObject *parent)
    : QObject(parent)
    , m_id(-1)
    , m_time(QTime(7, 0))
    , m_enabled(true)
    , m_repeatDays("")
    , m_melodyId("default")
    , m_melodyUrl("qrc:/sounds/default_alarm.mp3")  // ДОБАВИТЬ
    , m_playlistId("")
    , m_puzzleType("slide")
    , m_vibrationPattern("default")
    , m_volume(70)
    , m_duration(0)
    , m_snoozeToday(false)
    , m_cannotBeStopped(false)
{}

int AlarmData::id() const { return m_id; }
void AlarmData::setId(int id) { if (m_id != id) { m_id = id; emit idChanged(); } }

QTime AlarmData::time() const { return m_time; }
void AlarmData::setTime(const QTime &time) { if (m_time != time) { m_time = time; emit timeChanged(); } }

bool AlarmData::enabled() const { return m_enabled; }
void AlarmData::setEnabled(bool enabled) { if (m_enabled != enabled) { m_enabled = enabled; emit enabledChanged(); } }

QString AlarmData::repeatDays() const { return m_repeatDays; }
void AlarmData::setRepeatDays(const QString &repeatDays) { if (m_repeatDays != repeatDays) { m_repeatDays = repeatDays; emit repeatDaysChanged(); } }

QString AlarmData::melodyId() const { return m_melodyId; }
void AlarmData::setMelodyId(const QString &melodyId) { if (m_melodyId != melodyId) { m_melodyId = melodyId; emit melodyIdChanged(); } }

QString AlarmData::playlistId() const { return m_playlistId; }
void AlarmData::setPlaylistId(const QString &playlistId) { if (m_playlistId != playlistId) { m_playlistId = playlistId; emit playlistIdChanged(); } }

QString AlarmData::puzzleType() const { return m_puzzleType; }
void AlarmData::setPuzzleType(const QString &puzzleType) { if (m_puzzleType != puzzleType) { m_puzzleType = puzzleType; emit puzzleTypeChanged(); } }

QString AlarmData::vibrationPattern() const { return m_vibrationPattern; }
void AlarmData::setVibrationPattern(const QString &vibrationPattern) { if (m_vibrationPattern != vibrationPattern) { m_vibrationPattern = vibrationPattern; emit vibrationPatternChanged(); } }

int AlarmData::volume() const { return m_volume; }
void AlarmData::setVolume(int volume) { if (m_volume != volume) { m_volume = volume; emit volumeChanged(); } }

int AlarmData::duration() const { return m_duration; }
void AlarmData::setDuration(int duration) { if (m_duration != duration) { m_duration = duration; emit durationChanged(); } }

bool AlarmData::snoozeToday() const { return m_snoozeToday; }
void AlarmData::setSnoozeToday(bool snoozeToday) { if (m_snoozeToday != snoozeToday) { m_snoozeToday = snoozeToday; emit snoozeTodayChanged(); } }

bool AlarmData::cannotBeStopped() const { return m_cannotBeStopped; }
void AlarmData::setCannotBeStopped(bool cannotBeStopped) { if (m_cannotBeStopped != cannotBeStopped) { m_cannotBeStopped = cannotBeStopped; emit cannotBeStoppedChanged(); } }

QString AlarmData::melodyUrl() const
{
    return m_melodyUrl;
}

void AlarmData::setMelodyUrl(const QString &melodyUrl)
{
    if (m_melodyUrl != melodyUrl) {
        m_melodyUrl = melodyUrl;
        emit melodyUrlChanged();
    }
}