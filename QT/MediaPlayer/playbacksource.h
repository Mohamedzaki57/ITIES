#ifndef PLAYBACKSOURCE_H
#define PLAYBACKSOURCE_H

#include <QObject>
#include <QQmlEngine>
#include <QLoggingCategory>
#include<QMediaPlayer>

Q_DECLARE_LOGGING_CATEGORY(mediaPlayer)

class PlaybackSource : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use Player.local or player.radio or player.podcast")

public:
    explicit PlaybackSource(QObject *parent = nullptr);

    //what the player does after loading audio URL from its source
    enum class Start{
        Now,
        Wait,
        KeepUserChoise

    };
    Q_ENUM(Start)
    //1.Buttons
    virtual void next()=0;
    virtual void previous()=0;
    virtual bool conGoNext() const =0;
    virtual bool canGoPrevious() const=0;
    //2.what the player will report
    virtual void mediaStatusChanged(QMediaPlayer::MediaStatus status);
    virtual void mediaError(QMediaPlayer::Error err, const QString &message);
    virtual void positionChanged(qint64 position);
    virtual void stopped(); ///user press stop
    virtual void deactivate();
    // Show the file name as a audio title when no metaData avialable
    virtual QString fallbackTitle() const;

signals:
    void loadRequested(const QUrl &url ,PlaybackSource::Start start);
    void stopRequested();
    void errorOccurred(const QString &message);
    void navigationChanged();
};

#endif // PLAYBACKSOURCE_H
