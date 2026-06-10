#ifndef ALARMMODEL_H
#define ALARMMODEL_H

#include <QAbstractListModel>
#include "alarmmanager.h"

class AlarmModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        TimeRole,
        TimeStringRole,
        EnabledRole,
        RepeatDaysRole,
        MelodyIdRole,
        MelodyUrlRole,
        PlaylistIdRole,
        PuzzleTypeRole,
        VibrationPatternRole,
        VolumeRole,
        DurationRole
    };

    explicit AlarmModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void setAlarmManager(AlarmManager *manager);
    Q_INVOKABLE void addAlarm();
    Q_INVOKABLE void removeAlarm(int index);
    Q_INVOKABLE void setProperty(int index, const QString &property, const QVariant &value);
    Q_INVOKABLE QVariant get(int index, const QString &role) const;

signals:
    void countChanged();

private slots:
    void onAlarmsChanged();
    void onDataChanged(int index);

private:
    AlarmManager *m_manager;
};

#endif