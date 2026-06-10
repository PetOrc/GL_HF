#ifndef STORAGEMANAGER_H
#define STORAGEMANAGER_H

#include <QObject>
#include <QJsonArray>
#include <QJsonObject>
#include <QString>

class AlarmModel;
class AlarmData;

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

    Q_INVOKABLE void savePlaylists(const QJsonArray &playlists);
    Q_INVOKABLE QJsonArray loadPlaylists();

    Q_INVOKABLE void saveMelodies(const QJsonArray &melodies);
    Q_INVOKABLE QJsonArray loadMelodies();

    Q_INVOKABLE void saveSettings(const QJsonObject &settings);
    Q_INVOKABLE QJsonObject loadSettings();

signals:
    void storagePathChanged();
    void saveCompleted();
    void loadCompleted();

private:
    QString m_storagePath;
    QString getAlarmsFilePath() const;
    QString getPlaylistsFilePath() const;
    QString getMelodiesFilePath() const;
    QString getSettingsFilePath() const;
};

#endif