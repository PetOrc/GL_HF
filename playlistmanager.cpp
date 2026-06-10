#include "playlistmanager.h"
#include <QDebug>

PlaylistManager::PlaylistManager(QObject *parent)
    : QObject(parent)
    , m_nextId(0)
{
}

int PlaylistManager::count() const
{
    return m_playlists.size();
}

QString PlaylistManager::getName(int index) const
{
    if (index < 0 || index >= m_playlists.size()) return "";
    return m_playlists.at(index).name;
}

int PlaylistManager::getMelodyCount(int index) const
{
    if (index < 0 || index >= m_playlists.size()) return 0;
    return m_playlists.at(index).melodyIds.size();
}

QVariantList PlaylistManager::getMelodyIds(int index) const
{
    QVariantList result;
    if (index < 0 || index >= m_playlists.size()) return result;
    for (const QString &id : m_playlists.at(index).melodyIds) {
        result.append(id);
    }
    return result;
}

void PlaylistManager::addPlaylist(const QString &name)
{
    PlaylistItemData playlist;
    playlist.id = QString::number(m_nextId++);
    playlist.name = name;
    m_playlists.append(playlist);
    emit countChanged();
}

void PlaylistManager::removePlaylist(int index)
{
    if (index < 0 || index >= m_playlists.size()) return;
    m_playlists.removeAt(index);
    emit countChanged();
}

void PlaylistManager::renamePlaylist(int index, const QString &name)
{
    if (index < 0 || index >= m_playlists.size()) return;
    m_playlists[index].name = name;
    emit playlistChanged(index);
}

void PlaylistManager::addMelody(int playlistIndex, const QString &melodyId)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;
    m_playlists[playlistIndex].melodyIds.append(melodyId);
    emit playlistChanged(playlistIndex);
}

void PlaylistManager::removeMelody(int playlistIndex, int melodyPosition)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;
    if (melodyPosition < 0 || melodyPosition >= m_playlists[playlistIndex].melodyIds.size()) return;
    m_playlists[playlistIndex].melodyIds.removeAt(melodyPosition);
    emit playlistChanged(playlistIndex);
}

void PlaylistManager::moveMelody(int playlistIndex, int from, int to)
{
    if (playlistIndex < 0 || playlistIndex >= m_playlists.size()) return;
    if (from < 0 || from >= m_playlists[playlistIndex].melodyIds.size()) return;
    if (to < 0 || to >= m_playlists[playlistIndex].melodyIds.size()) return;
    if (from == to) return;

    QString id = m_playlists[playlistIndex].melodyIds.takeAt(from);
    m_playlists[playlistIndex].melodyIds.insert(to, id);
    emit playlistChanged(playlistIndex);
}

QJsonArray PlaylistManager::toJson() const
{
    QJsonArray array;
    for (const PlaylistItemData &playlist : m_playlists) {
        QJsonObject obj;
        obj["id"] = playlist.id;
        obj["name"] = playlist.name;
        QJsonArray melodyArray;
        for (const QString &id : playlist.melodyIds) {
            melodyArray.append(id);
        }
        obj["melodyIds"] = melodyArray;
        array.append(obj);
    }
    return array;
}

void PlaylistManager::fromJson(const QJsonArray &array)
{
    m_playlists.clear();
    m_nextId = 0;

    for (const QJsonValue &value : array) {
        QJsonObject obj = value.toObject();
        PlaylistItemData playlist;
        playlist.id = obj["id"].toString();
        playlist.name = obj["name"].toString();

        QJsonArray melodyArray = obj["melodyIds"].toArray();
        for (const QJsonValue &melVal : melodyArray) {
            playlist.melodyIds.append(melVal.toString());
        }

        int idNum = playlist.id.toInt();
        if (idNum >= m_nextId) m_nextId = idNum + 1;
        m_playlists.append(playlist);
    }
    emit countChanged();
}