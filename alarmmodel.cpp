#include "alarmmodel.h"
#include <QDateTime>

AlarmModel::AlarmModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_nextId(0)
{
    addAlarm();
    addAlarm();
    if (m_alarms.size() >= 2) {
        m_alarms[1]->setEnabled(false);
        m_alarms[1]->setPuzzleType("math");
        m_alarms[1]->setVibrationPattern("short");
        m_alarms[1]->setDuration(1);
    }
}

int AlarmModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_alarms.size();
}

QVariant AlarmModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_alarms.size())
        return QVariant();

    AlarmData *alarm = m_alarms.at(index.row());

    switch (role) {
    case IdRole: return alarm->id();
    case TimeRole: return alarm->time();
    case TimeStringRole: return alarm->time().toString("hh:mm");
    case EnabledRole: return alarm->enabled();
    case RepeatDaysRole: return alarm->repeatDays();
    case MelodyIdRole: return alarm->melodyId();
    case MelodyUrlRole: return alarm->melodyUrl();
    case PlaylistIdRole: return alarm->playlistId();
    case PuzzleTypeRole: return alarm->puzzleType();
    case VibrationPatternRole: return alarm->vibrationPattern();
    case VolumeRole: return alarm->volume();
    case DurationRole: return alarm->duration();
    case SnoozeTodayRole: return alarm->snoozeToday();
    case CannotBeStoppedRole: return alarm->cannotBeStopped();
    default: return QVariant();
    }
}

QHash<int, QByteArray> AlarmModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[TimeRole] = "time";
    roles[TimeStringRole] = "timeString";
    roles[EnabledRole] = "enabled";
    roles[RepeatDaysRole] = "repeatDays";
    roles[MelodyIdRole] = "melodyId";
    roles[MelodyUrlRole] = "melodyUrl";
    roles[PlaylistIdRole] = "playlistId";
    roles[PuzzleTypeRole] = "puzzleType";
    roles[VibrationPatternRole] = "vibrationPattern";
    roles[VolumeRole] = "volume";
    roles[DurationRole] = "duration";
    roles[SnoozeTodayRole] = "snoozeToday";
    roles[CannotBeStoppedRole] = "cannotBeStopped";
    return roles;
}

void AlarmModel::addAlarm()
{
    QDateTime now = QDateTime::currentDateTime();
    QTime time = now.time().addSecs(60);
    if (time.hour() >= 24) time = QTime(0, time.minute());

    beginInsertRows(QModelIndex(), m_alarms.size(), m_alarms.size());
    AlarmData *alarm = new AlarmData(this);
    alarm->setId(m_nextId++);
    alarm->setTime(time);
    alarm->setMelodyUrl("qrc:/sounds/default_alarm.mp3");
    m_alarms.append(alarm);
    endInsertRows();
    emit countChanged();
}

void AlarmModel::removeAlarm(int index)
{
    if (index < 0 || index >= m_alarms.size()) return;

    beginRemoveRows(QModelIndex(), index, index);
    delete m_alarms.takeAt(index);
    endRemoveRows();
    emit countChanged();
}

void AlarmModel::setProperty(int idx, const QString &property, const QVariant &value)
{
    if (idx < 0 || idx >= m_alarms.size()) return;

    AlarmData *alarm = m_alarms.at(idx);

    if (property == "time") alarm->setTime(value.toTime());
    else if (property == "timeString") alarm->setTime(QTime::fromString(value.toString(), "hh:mm"));
    else if (property == "enabled") alarm->setEnabled(value.toBool());
    else if (property == "repeatDays") alarm->setRepeatDays(value.toString());
    else if (property == "puzzleType") alarm->setPuzzleType(value.toString());
    else if (property == "melodyId") alarm->setMelodyId(value.toString());
    else if (property == "melodyUrl") alarm->setMelodyUrl(value.toString());
    else if (property == "vibrationPattern") alarm->setVibrationPattern(value.toString());
    else if (property == "duration") alarm->setDuration(value.toInt());
    else if (property == "volume") alarm->setVolume(value.toInt());

    QModelIndex modelIndex = QAbstractListModel::index(idx, 0);
    emit dataChanged(modelIndex, modelIndex);
}

QVariant AlarmModel::get(int index, const QString &role) const
{
    if (index < 0 || index >= m_alarms.size()) return QVariant();

    AlarmData *alarm = m_alarms.at(index);

    if (role == "id") return alarm->id();
    if (role == "time") return alarm->time();
    if (role == "timeString") return alarm->time().toString("hh:mm");
    if (role == "enabled") return alarm->enabled();
    if (role == "repeatDays") return alarm->repeatDays();
    if (role == "puzzleType") return alarm->puzzleType();
    if (role == "melodyId") return alarm->melodyId();
    if (role == "melodyUrl") return alarm->melodyUrl();
    if (role == "vibrationPattern") return alarm->vibrationPattern();
    if (role == "duration") return alarm->duration();
    if (role == "volume") return alarm->volume();

    return QVariant();
}