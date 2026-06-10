#ifndef PLAYLISTMODEL_H
#define PLAYLISTMODEL_H

#include <QAbstractListModel>
#include <QList>
#include <QJsonArray>

struct PlaylistData {
    int id;
    QString name;
    QList<int> melodyIds; // ID мелодий в порядке воспроизведения
};

class PlaylistModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        MelodyIdsRole,
        MelodyCountRole
    };

    explicit PlaylistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addPlaylist(const QString &name);
    Q_INVOKABLE void removePlaylist(int index);
    Q_INVOKABLE void renamePlaylist(int index, const QString &newName);
    Q_INVOKABLE void addMelodyToPlaylist(int playlistIndex, int melodyId);
    Q_INVOKABLE void removeMelodyFromPlaylist(int playlistIndex, int melodyPosition);
    Q_INVOKABLE void moveMelody(int playlistIndex, int from, int to);
    Q_INVOKABLE QVariantList getMelodyIds(int playlistIndex) const;

    Q_INVOKABLE QJsonArray toJson() const;
    Q_INVOKABLE void fromJson(const QJsonArray &array);

signals:
    void countChanged();
    void playlistChanged(int index);

private:
    QList<PlaylistData> m_playlists;
    int m_nextId;
};

#endif // PLAYLISTMODEL_H