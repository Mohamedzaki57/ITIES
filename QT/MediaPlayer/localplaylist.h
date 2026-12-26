#ifndef LOCALPLAYLIST_H
#define LOCALPLAYLIST_H

#include <QObject>
#include <QQmlEngine>

class LocalPlaylist : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit LocalPlaylist(QObject *parent = nullptr);

signals:
};

#endif // LOCALPLAYLIST_H
