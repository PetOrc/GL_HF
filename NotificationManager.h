#ifndef NOTIFICATIONMANAGER_H
#define NOTIFICATIONMANAGER_H

#include <QObject>

class NotificationManager : public QObject
{
    Q_OBJECT

public:
    explicit NotificationManager(QObject *parent = nullptr);

    Q_INVOKABLE void showNotification(const QString &title, const QString &message);
    Q_INVOKABLE void cancelNotification(int id);

signals:
    void notificationClicked();
};

#endif // NOTIFICATIONMANAGER_H