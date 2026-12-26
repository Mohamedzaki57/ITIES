#include "playbacksource.h"

PlaybackSource::PlaybackSource(QObject *parent)
    : QObject{parent}
{}

void PlaybackSource::mediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    Q_UNUSED(status);

}

void PlaybackSource::mediaError(QMediaPlayer::Error err, const QString &message)
{
    Q_UNUSED(err);
    qCWarning(mediaPlayer)<<"Playback Error: "<<message;
    emit errorOccurred(message);


}

void PlaybackSource::positionChanged(qint64 position)
{
    Q_UNUSED(position);

}

void PlaybackSource::stopped()
{

}

void PlaybackSource::deactivate()
{

}

QString PlaybackSource::fallbackTitle() const
{
    return QString();
}
