#include "storagemanager.h"
#include "alarmmodel.h"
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

QString StorageManager::storagePath() const { return m_storagePath; }

void StorageManager::setStoragePath(const QString &path)
{
    if (m_storagePath != path) {
        m_storagePath = path;
        QDir().mkpath(m_storagePath);
        emit storagePathChanged();
    }
}

QString StorageManager::getAlarmsFilePath() const { return m_storagePath + "/alarms.json"; }
QString StorageManager::getPlaylistsFilePath() const { return m_storagePath + "/playlists.json"; }
QString StorageManager::getMelodiesFilePath() const { return m_storagePath + "/melodies.json"; }
QString StorageManager::getSettingsFilePath() const { return m_storagePath + "/settings.json"; }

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
        alarmObj["repeatDays"] = model->get(i, "repeatDays").toString();
        alarmObj["puzzleType"] = model->get(i, "puzzleType").toString();
        alarmObj["melodyUrl"] = model->get(i, "melodyUrl").toString();
        alarmObj["vibrationPattern"] = model->get(i, "vibrationPattern").toString();
        alarmObj["duration"] = model->get(i, "duration").toInt();
        alarmObj["volume"] = model->get(i, "volume").toInt();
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

    while (model->rowCount() > 0) model->removeAlarm(0);

    for (int i = 0; i < alarmsArray.size(); ++i) {
        QJsonObject alarmObj = alarmsArray[i].toObject();
        model->addAlarm();
        int lastIndex = model->rowCount() - 1;
        model->setProperty(lastIndex, "timeString", alarmObj["time"].toString());
        model->setProperty(lastIndex, "enabled", alarmObj["enabled"].toBool());
        model->setProperty(lastIndex, "repeatDays", alarmObj["repeatDays"].toString());
        model->setProperty(lastIndex, "puzzleType", alarmObj["puzzleType"].toString());
        model->setProperty(lastIndex, "melodyUrl", alarmObj["melodyUrl"].toString());
        model->setProperty(lastIndex, "vibrationPattern", alarmObj["vibrationPattern"].toString());
        model->setProperty(lastIndex, "duration", alarmObj["duration"].toInt());
        model->setProperty(lastIndex, "volume", alarmObj["volume"].toInt());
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
    if (doc.isNull()) return QJsonObject();
    return doc.object();
}

void StorageManager::savePlaylists(const QJsonArray &playlists)
{
    QFile file(getPlaylistsFilePath());
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(playlists).toJson());
        file.close();
        qDebug() << "Playlists saved";
    }
}

QJsonArray StorageManager::loadPlaylists()
{
    QFile file(getPlaylistsFilePath());
    if (!file.exists() || !file.open(QIODevice::ReadOnly)) {
        return QJsonArray();
    }
    QByteArray data = file.readAll();
    file.close();
    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) return QJsonArray();
    return doc.array();
}

void StorageManager::saveMelodies(const QJsonArray &melodies)
{
    QFile file(getMelodiesFilePath());
    if (file.open(QIODevice::WriteOnly)) {
        file.write(QJsonDocument(melodies).toJson());
        file.close();
        qDebug() << "Melodies saved";
    }
}

QJsonArray StorageManager::loadMelodies()
{
    QFile file(getMelodiesFilePath());
    if (!file.exists() || !file.open(QIODevice::ReadOnly)) {
        return QJsonArray();
    }
    QByteArray data = file.readAll();
    file.close();
    QJsonDocument doc = QJsonDocument::fromJson(data);
    if (doc.isNull()) return QJsonArray();
    return doc.array();
}