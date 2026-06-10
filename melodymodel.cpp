#include "melodymodel.h"
#include <QDebug>
#include <QDir>
#include <QStandardPaths>
#include <QFileInfo>

MelodyModel::MelodyModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_nextId(0)
{
    loadSystemMelodies();
    loadUserMelodies();
}

int MelodyModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_melodies.size();
}

QVariant MelodyModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_melodies.size())
        return QVariant();

    const MelodyData &melody = m_melodies.at(index.row());

    switch (role) {
    case IdRole: return melody.id;
    case NameRole: return melody.name;
    case UrlRole: return melody.url;
    case DurationRole: return melody.duration;
    case IsSystemRole: return melody.isSystem;
    default: return QVariant();
    }
}

QHash<int, QByteArray> MelodyModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[NameRole] = "name";
    roles[UrlRole] = "url";
    roles[DurationRole] = "duration";
    roles[IsSystemRole] = "isSystem";
    return roles;
}

void MelodyModel::addMelody(const QString &name, const QString &url, const QString &duration)
{
    beginInsertRows(QModelIndex(), m_melodies.size(), m_melodies.size());
    MelodyData melody;
    melody.id = m_nextId++;
    melody.name = name;
    melody.url = url;
    melody.duration = duration;
    melody.isSystem = false;
    m_melodies.append(melody);
    endInsertRows();
    emit countChanged();
}

void MelodyModel::removeMelody(int index)
{
    if (index < 0 || index >= m_melodies.size()) return;
    if (m_melodies.at(index).isSystem) return; // Не удаляем системные

    beginRemoveRows(QModelIndex(), index, index);
    m_melodies.removeAt(index);
    endRemoveRows();
    emit countChanged();
}

void MelodyModel::loadSystemMelodies()
{
    addMelody("По умолчанию", "qrc:/sounds/default_alarm.mp3", "0:30");
    addMelody("Рассвет", "qrc:/sounds/alarm.mp3", "1:15");
    addMelody("Морской прибой", "", "2:00");
    addMelody("Классический", "", "0:45");
    addMelody("Электроника", "", "1:30");
}

void MelodyModel::loadUserMelodies()
{
    QString userPath = QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation) + "/AlarmerMelodies";
    QDir dir(userPath);
    if (!dir.exists()) return;

    QStringList audioFiles = dir.entryList(QStringList() << "*.mp3" << "*.wav" << "*.ogg", QDir::Files);
    for (const QString &file : audioFiles) {
        addMelody(file, userPath + "/" + file, "???");
    }
}