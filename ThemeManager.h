#ifndef THEMEMANAGER_H
#define THEMEMANAGER_H

#include <QObject>
#include <QColor>

class ThemeManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool isDark READ isDark WRITE setIsDark NOTIFY isDarkChanged)
    Q_PROPERTY(QString backgroundColor READ backgroundColor NOTIFY themeChanged)
    Q_PROPERTY(QString cardColor READ cardColor NOTIFY themeChanged)
    Q_PROPERTY(QString accentColor READ accentColor NOTIFY themeChanged)
    Q_PROPERTY(QString textColor READ textColor NOTIFY themeChanged)
    Q_PROPERTY(QString secondaryTextColor READ secondaryTextColor NOTIFY themeChanged)

public:
    explicit ThemeManager(QObject *parent = nullptr);

    bool isDark() const;
    void setIsDark(bool dark);

    QString backgroundColor() const;
    QString cardColor() const;
    QString accentColor() const;
    QString textColor() const;
    QString secondaryTextColor() const;

signals:
    void isDarkChanged();
    void themeChanged();

private:
    bool m_isDark;
};

#endif