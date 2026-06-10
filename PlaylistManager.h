#ifndef PLAYLISTMANAGER_H
#define PLAYLISTMANAGER_H

#include <QObject>
#include <QList>
#include <QJsonArray>
#include <QJsonObject>
#include <QString>

struct PlaylistItemData {
    QString id;
    QString name;
    QList<QString> melodyIds;
};

class PlaylistManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    explicit PlaylistManager(QObject *parent = nullptr);

    int count() const;
    Q_INVOKABLE QString getName(int index) const;
    Q_INVOKABLE int getMelodyCount(int index) const;
    Q_INVOKABLE QVariantList getMelodyIds(int index) const;

    Q_INVOKABLE void addPlaylist(const QString &name);
    Q_INVOKABLE void removePlaylist(int index);
    Q_INVOKABLE void renamePlaylist(int index, const QString &name);
    Q_INVOKABLE void addMelody(int playlistIndex, const QString &melodyId);
    Q_INVOKABLE void removeMelody(int playlistIndex, int melodyPosition);
    Q_INVOKABLE void moveMelody(int playlistIndex, int from, int to);

    QJsonArray toJson() const;
    void fromJson(const QJsonArray &array);

signals:
    void countChanged();
    void playlistChanged(int index);

private:
    QList<PlaylistItemData> m_playlists;
    int m_nextId;
};

#endif