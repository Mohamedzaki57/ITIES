#include "playbacksource.h"

PlaybackSource::PlaybackSource(QObject *parent)
    : QObject{parent}
{}

void PlaybackSource::next()
{

}

void PlaybackSource::previous()
{

}

void PlaybackSource::conGoNext() const
{

}

void PlaybackSource::canGoPrevious() const
{

}

void PlaybackSource::mediaStatusChanged(QMediaPlayer::MediaStatus status)
{

}

void PlaybackSource::mediaError(QMediaPlayer::Error err, const QString &message)
{

}

void PlaybackSource::positionChanged(qint64 position)
{

}

void PlaybackSource::stopped()
{

}

void PlaybackSource::deactivate()
{

}

QString PlaybackSource::fallbackTitle() const
{

}
