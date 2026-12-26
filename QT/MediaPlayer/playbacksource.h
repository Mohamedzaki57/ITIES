#ifndef PLAYBACKSOURCE_H
#define PLAYBACKSOURCE_H

#include <QObject>
#include <QQmlEngine>

class PlaybackSource : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit PlaybackSource(QObject *parent = nullptr);

signals:
};

#endif // PLAYBACKSOURCE_H
