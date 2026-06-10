#include "thememanager.h"

ThemeManager::ThemeManager(QObject *parent)
    : QObject(parent)
    , m_isDark(true)
{
}

bool ThemeManager::isDark() const
{
    return m_isDark;
}

void ThemeManager::setIsDark(bool dark)
{
    if (m_isDark == dark) return;
    m_isDark = dark;
    emit isDarkChanged();
    emit themeChanged();
}

QString ThemeManager::backgroundColor() const
{
    return m_isDark ? "#0a1a14" : "#f5f5f5";
}

QString ThemeManager::cardColor() const
{
    return m_isDark ? "#1a2a24" : "#ffffff";
}

QString ThemeManager::accentColor() const
{
    return "#3d6b57";
}

QString ThemeManager::textColor() const
{
    return m_isDark ? "#ffffff" : "#333333";
}

QString ThemeManager::secondaryTextColor() const
{
    return m_isDark ? "#8a9b95" : "#999999";
}