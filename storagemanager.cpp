#include "storagemanager.h"
#include "alarmmodel.h"
#include "playlistmodel.h"  // Добавить этот include
#include <QFile>
#include <QDir>
#include <QDebug>
#include <QStandardPaths>
#include <QJsonArray>
#include <QJsonObject>
#include <QDateTime>

StorageManager::StorageManager(QObject *parent)
    : QObject(parent)
{
    m_storagePath = QStandardPaths::writableLocation(QStandardPaths::AppLocalDataLocation);
    QDir().mkpath(m_storagePath);
    qDebug() << "Storage path:" << m_storagePath;
}

QString StorageManager::storagePath() const
{
    return m_storagePath;
}

void StorageManager::setStoragePath(const QString &path)
{
    if (m_storagePath != path) {
        m_storagePath = path;
        QDir().mkpath(m_storagePath);
        emit storagePathChanged();
    }
}

QString StorageManager::getAlarmsFilePath() const
{
    return m_storagePath + "/alarms.json";
}

QString StorageManager::getSettingsFilePath() const
{
    return m_storagePath + "/settings.json";
}

QString StorageManager::getPlaylistsFilePath() const
{
    return m_storagePath + "/playlists.json";
}

void StorageManager::saveAlarms(AlarmModel *model)
{
    if (!model) return;

    QJsonArray alarmsArray;
    int count = model->rowCount();

    for (int i = 0; i < count; ++i) {
        QJsonObject alarmObj;
        alarmObj["id"] = model->get(i, "id").toInt();
        alarmObj["time"] = model->get(i, "timeString").toString();
        alarmObj["enabled"] = model->get(i, "enabled").toBool();
        alarmObj["puzzleType"] = model->get(i, "puzzleType").toString();
        alarmObj["melodyId"] = model->get(i, "melodyId").toString();
        alarmObj["melodyUrl"] = model->get(i, "melodyUrl").toString();
        alarmObj["vibrationPattern"] = model->get(i, "vibrationPattern").toString();
        alarmObj["duration"] = model->get(i, "duration").toInt();
        alarmsArray.append(alarmObj);
    }

    QJsonObject root;
    root["alarms"] = alarmsArray;
    root["version"] = 1;
    root["lastModified"] = QDateTime::currentDateTime().toString(Qt::ISODate);

    QFile file(getAlarmsFilePath());
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(root).toJson());
        file.close();
        qDebug() << "Alarms saved:" << count;
        emit saveCompleted();
    } else {
        qDebug() << "Failed to save alarms:" << file.errorString();
    }
}

void StorageManager::loadAlarms(AlarmModel *model)
{
    if (!model) return;

    QFile file(getAlarmsFilePath());
    if (!file.exists()) {
        qDebug() << "No alarms file found, using defaults";
        emit loadCompleted();
        return;
    }

    if (!file.open(QIODevice::ReadOnly)) {
        qDebug() << "Failed to open alarms file:" << file.errorString();
        emit loadCompleted();
        return;
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) {
        qDebug() << "Invalid JSON in alarms file";
        emit loadCompleted();
        return;
    }

    QJsonObject root = doc.object();
    QJsonArray alarmsArray = root["alarms"].toArray();

    while (model->rowCount() > 0) {
        model->removeAlarm(0);
    }

    for (const QJsonValue &value : alarmsArray) {
        QJsonObject alarmObj = value.toObject();
        model->addAlarm();
        int lastIndex = model->rowCount() - 1;

        model->setProperty(lastIndex, "timeString", alarmObj["time"].toString());
        model->setProperty(lastIndex, "enabled", alarmObj["enabled"].toBool());
        model->setProperty(lastIndex, "puzzleType", alarmObj["puzzleType"].toString());
        model->setProperty(lastIndex, "melodyId", alarmObj["melodyId"].toString());
        model->setProperty(lastIndex, "melodyUrl", alarmObj["melodyUrl"].toString());
        model->setProperty(lastIndex, "vibrationPattern", alarmObj["vibrationPattern"].toString());
        model->setProperty(lastIndex, "duration", alarmObj["duration"].toInt());
    }

    qDebug() << "Alarms loaded:" << alarmsArray.size();
    emit loadCompleted();
}

void StorageManager::saveSettings(const QJsonObject &settings)
{
    QFile file(getSettingsFilePath());
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(settings).toJson());
        file.close();
        qDebug() << "Settings saved";
    }
}

QJsonObject StorageManager::loadSettings()
{
    QFile file(getSettingsFilePath());
    if (!file.exists() || !file.open(QIODevice::ReadOnly)) {
        return QJsonObject();
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) {
        return QJsonObject();
    }

    return doc.object();
}

// Реализация методов для плейлистов
void StorageManager::savePlaylists(PlaylistModel *model)
{
    if (!model) return;

    QFile file(getPlaylistsFilePath());
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(model->toJson()).toJson());
        file.close();
        qDebug() << "Playlists saved";
    } else {
        qDebug() << "Failed to save playlists:" << file.errorString();
    }
}

void StorageManager::loadPlaylists(PlaylistModel *model)
{
    if (!model) return;

    QFile file(getPlaylistsFilePath());
    if (!file.exists()) {
        qDebug() << "No playlists file found";
        return;
    }

    if (!file.open(QIODevice::ReadOnly)) {
        qDebug() << "Failed to open playlists file:" << file.errorString();
        return;
    }

    QByteArray data = file.readAll();
    file.close();

    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) {
        qDebug() << "Invalid JSON in playlists file";
        return;
    }

    model->fromJson(doc.array());
    qDebug() << "Playlists loaded";
}