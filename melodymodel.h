#ifndef MELODYMODELL_H
#define MELODYMODELL_H

#include <QAbstractListModel>
#include <QList>
#include <QUrl>

struct MelodyData {
    int id;
    QString name;
    QString url;
    QString duration;
    bool isSystem;
};

class MelodyModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        UrlRole,
        DurationRole,
        IsSystemRole
    };

    explicit MelodyModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addMelody(const QString &name, const QString &url, const QString &duration);
    Q_INVOKABLE void removeMelody(int index);
    Q_INVOKABLE void loadSystemMelodies();
    Q_INVOKABLE void loadUserMelodies();

signals:
    void countChanged();

private:
    QList<MelodyData> m_melodies;
    int m_nextId;
};

#endif // MELODYMODELL_H