#ifndef STORAGEMANAGER_H
#define STORAGEMANAGER_H

#include <QObject>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QString>

class AlarmModel;
class PlaylistModel;  // forward declaration

class StorageManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString storagePath READ storagePath WRITE setStoragePath NOTIFY storagePathChanged)

public:
    explicit StorageManager(QObject *parent = nullptr);

    QString storagePath() const;
    void setStoragePath(const QString &path);

    Q_INVOKABLE void saveAlarms(AlarmModel *model);
    Q_INVOKABLE void loadAlarms(AlarmModel *model);
    Q_INVOKABLE void saveSettings(const QJsonObject &settings);
    Q_INVOKABLE QJsonObject loadSettings();

    // Добавляем методы для плейлистов
    Q_INVOKABLE void savePlaylists(PlaylistModel *model);
    Q_INVOKABLE void loadPlaylists(PlaylistModel *model);

signals:
    void storagePathChanged();
    void saveCompleted();
    void loadCompleted();

private:
    QString m_storagePath;
    QString getAlarmsFilePath() const;
    QString getSettingsFilePath() const;
    QString getPlaylistsFilePath() const;  // Добавить
};

#endif // STORAGEMANAGER_H