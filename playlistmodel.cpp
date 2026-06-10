#include "playlistmodel.h"
#include <QDebug>
#include <QJsonArray>
#include <QJsonObject>

PlaylistModel::PlaylistModel(QObject *parent)
    : QAbstractListModel(parent)
    , m_nextId(0)
{
}

int PlaylistModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent)
    return m_playlists.size();
}

QVariant PlaylistModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() < 0 || index.row() >= m_playlists.size())
        return QVariant();

    const PlaylistData &playlist = m_playlists.at(index.row());

    switch (role) {
    case IdRole: return playlist.id;
    case NameRole: return playlist.name;
    case MelodyIdsRole: return QVariant::fromValue(playlist.melodyIds);
    case MelodyCountRole: return playlist.melodyIds.size();
    default: return QVariant();
    }
}

QHash<int, QByteArray> PlaylistModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[NameRole] = "name";
    roles[MelodyIdsRole] = "melodyIds";
    roles[MelodyCountRole] = "melodyCount";
    return roles;
}

void PlaylistModel::addPlaylist(const QString &name)
{
    beginInsertRows(QModelIndex(), m_playlists.size(), m_playlists.size());
    PlaylistData playlist;
    playlist.id = m_nextId++;
    playlist.name = name;
    m_playlists.append(playlist);
    endInsertRows();
    emit countChanged();
}

void PlaylistModel::removePlaylist(int index)
{
    if (index < 0 || index >= m_playlists.size()) return;

    beginRemoveRows(QModelIndex(), index, index);
    m_playlists.removeAt(index);
    endRemoveRows();
    emit countChanged();
}

void PlaylistModel::renamePlaylist(int index, const QString &newName)
{
    if (index < 0 || index >= m_playlists.size()) return;

    m_playlists[index].name = newName;
    QModelIndex idx = this->index(index, 0);
    emit dataChanged(idx, idx);
    emit playlistChanged(index);
}

void PlaylistModel::addMelodyToPlaylist(int playlistIndex, int melodyId)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;

    m_playlists[playlistIndex].melodyIds.append(melodyId);
    emit playlistChanged(playlistIndex);
}

void PlaylistModel::removeMelodyFromPlaylist(int playlistIndex, int melodyPosition)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;
    if (melodyPosition < 0 || melodyPosition >= m_playlists[playlistIndex].melodyIds.size()) return;

    m_playlists[playlistIndex].melodyIds.removeAt(melodyPosition);
    emit playlistChanged(playlistIndex);
}

void PlaylistModel::moveMelody(int playlistIndex, int from, int to)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;
    if (from < 0 || from >= m_playlists[playlistIndex].melodyIds.size()) return;
    if (to < 0 || to >= m_playlists[playlistIndex].melodyIds.size()) return;
    if (from == to) return;

    int id = m_playlists[playlistIndex].melodyIds.takeAt(from);
    m_playlists[playlistIndex].melodyIds.insert(to, id);
    emit playlistChanged(playlistIndex);
}

QVariantList PlaylistModel::getMelodyIds(int playlistIndex) const
{
    QVariantList result;
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return result;

    for (int id : m_playlists.at(playlistIndex).melodyIds) {
        result.append(id);
    }
    return result;
}

QJsonArray PlaylistModel::toJson() const
{
    QJsonArray array;
    for (const PlaylistData &playlist : m_playlists) {
        QJsonObject obj;
        obj["id"] = playlist.id;
        obj["name"] = playlist.name;
        QJsonArray melodyArray;
        for (int id : playlist.melodyIds) {
            melodyArray.append(id);
        }
        obj["melodyIds"] = melodyArray;
        array.append(obj);
    }
    return array;
}

void PlaylistModel::fromJson(const QJsonArray &array)
{
    beginResetModel();
    m_playlists.clear();
    m_nextId = 0;

    for (const QJsonValue &value : array) {
        QJsonObject obj = value.toObject();
        PlaylistData playlist;
        playlist.id = obj["id"].toInt();
        playlist.name = obj["name"].toString();

        QJsonArray melodyArray = obj["melodyIds"].toArray();
        for (const QJsonValue &melVal : melodyArray) {
            playlist.melodyIds.append(melVal.toInt());
        }

        if (playlist.id >= m_nextId) m_nextId = playlist.id + 1;
        m_playlists.append(playlist);
    }
    endResetModel();
    emit countChanged();
}