#include "notificationmanager.h"
#include <QDebug>

#ifdef Q_OS_ANDROID
#include <QtAndroid>
#include <QAndroidJniObject>
#endif

NotificationManager::NotificationManager(QObject *parent) : QObject(parent) {}

void NotificationManager::showNotification(const QString &title, const QString &message)
{
    qDebug() << "Notification:" << title << "-" << message;

#ifdef Q_OS_ANDROID
    // Android уведомление через JNI
    QtAndroid::runOnAndroidThread([=]() {
        QAndroidJniObject::callStaticMethod<void>(
            "org/qtproject/example/NotificationHelper",
            "showNotification",
            "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V",
            QtAndroid::androidContext().object(),
            QAndroidJniObject::fromString(title).object(),
            QAndroidJniObject::fromString(message).object()
            );
    });
#else
    // На десктопе просто выводим в консоль
    qDebug() << "🔔" << title << "-" << message;
#endif
}

void NotificationManager::cancelNotification(int id)
{
    Q_UNUSED(id)
    qDebug() << "Cancel notification:" << id;
}