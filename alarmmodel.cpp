#include "alarmmodel.h"

AlarmModel::AlarmModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_manager(nullptr)
{
}

int AlarmModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_manager ? m_manager->count() : 0;
}

QVariant AlarmModel::data(const QModelIndex &index, int role) const
{
    if (!m_manager || !index.isValid()) return QVariant();
    AlarmData *alarm = m_manager->get(index.row());
    if (!alarm) return QVariant();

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
    return roles;
}

void AlarmModel::setAlarmManager(AlarmManager *manager)
{
    if (m_manager == manager) return;
    if (m_manager) {
        disconnect(m_manager, nullptr, this, nullptr);
    }
    m_manager = manager;
    if (m_manager) {
        connect(m_manager, &AlarmManager::countChanged, this, &AlarmModel::onAlarmsChanged);
        connect(m_manager, &AlarmManager::dataChanged, this, &AlarmModel::onDataChanged);
    }
    onAlarmsChanged();
}

void AlarmModel::addAlarm()
{
    if (m_manager) m_manager->addAlarm();
}

void AlarmModel::removeAlarm(int index)
{
    if (m_manager) m_manager->removeAlarm(index);
}

void AlarmModel::setProperty(int index, const QString &property, const QVariant &value)
{
    if (!m_manager) return;
    QJsonObject obj;
    obj[property] = value.toJsonValue();
    m_manager->updateAlarm(index, obj);
}

QVariant AlarmModel::get(int index, const QString &role) const
{
    if (!m_manager) return QVariant();
    AlarmData *alarm = m_manager->get(index);
    if (!alarm) return QVariant();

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

void AlarmModel::onAlarmsChanged()
{
    beginResetModel();
    endResetModel();
    emit countChanged();
}

void AlarmModel::onDataChanged(int index)
{
    if (index < 0 || index >= rowCount()) return;
    QModelIndex idx = this->index(index, 0);
    emit dataChanged(idx, idx);
}