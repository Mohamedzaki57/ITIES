#include "audioplayer.h"
#include<QBuffer>
Q_LOGGING_CATEGORY(mediaPlayer,"app.mediaPlayer")
AudioPlayer::AudioPlayer(QObject *parent): QObject{parent}
{
    m_mediaPlayer = new QMediaPlayer(this);
    m_audioOutput = new QAudioOutput(this);
    m_mediaPlayer->setAudioOutput(m_audioOutput);
    m_audioOutput->setVolume(0.5);

    ////
    connect(m_mediaPlayer ,&QMediaPlayer::positionChanged ,this,&AudioPlayer::positionChanged);
    connect(m_mediaPlayer ,&QMediaPlayer::durationChanged ,this,&AudioPlayer::durationChanged);
    connect(m_mediaPlayer ,&QMediaPlayer::playingChanged ,this,&AudioPlayer::playingStateChanged);
    connect(m_audioOutput ,&QAudioOutput::mutedChanged ,this,&AudioPlayer::muteStateChanged);
    connect(m_audioOutput ,&QAudioOutput::volumeChanged ,this,&AudioPlayer::volumeChanged);

    m_localPlaylist=new LocalPlaylist(this);
    m_active =m_localPlaylist;
    addSource(m_localPlaylist);
    ////new source

    connect(this,&AudioPlayer::sourceChanged,this,&AudioPlayer::navigationChanged);
    //errors
    connect(m_mediaPlayer ,&QMediaPlayer::errorOccurred ,this,[this](QMediaPlayer::Error err){
        if(err!=QMediaPlayer::NoError){
            m_errorString=m_mediaPlayer->errorString();
            m_active->mediaError(err,m_errorString);

        }

    });

    connect(m_mediaPlayer ,&QMediaPlayer::positionChanged ,this,[this](qint64 position){
        m_active->positionChanged(position);
    });


    ///metaData
    connect(m_mediaPlayer ,&QMediaPlayer::metaDataChanged , this,[this](){
        QMediaMetaData metaData =m_mediaPlayer->metaData();
        m_audioTitle=metaData.stringValue(QMediaMetaData::Title);
        //if the title metaData not available
        if(m_audioTitle.isEmpty()){
            m_audioTitle=m_active->fallbackTitle();
        }
        m_audioAuthor=metaData.stringValue(QMediaMetaData::Author);
        m_audioAlbum=metaData.stringValue(QMediaMetaData::AlbumTitle);
        m_audioType=metaData.stringValue(QMediaMetaData::Genre);
        m_audioAuthor=metaData.stringValue(QMediaMetaData::ContributingArtist);

        m_audioImg = metaData.value(QMediaMetaData::CoverArtImage).value<QImage>();
        // if (m_audioImg.isNull())
        //     m_audioImg = metaData.value(QMediaMetaData::ThumbnailImage).value<QImage>();
        QByteArray pixelBytes;
        QBuffer buffer(&pixelBytes);
        m_audioImg.save(&buffer,"PNG");
        //we need to convert binary png bytes for string
        //we need to convert bytes to string (cast to string)
        m_imgUrl=m_audioImg.isNull() ? QString() : "data:image?png;base64,"+QString::fromLatin1(pixelBytes.toBase64());

        emit metaDataChanged();
        qCDebug(mediaPlayer)<<"Title :"<<m_audioTitle;
        qCDebug(mediaPlayer)<<"Author :"<<m_audioAuthor;
        qCDebug(mediaPlayer)<<"Album :"<<m_audioAlbum;
        qCDebug(mediaPlayer)<<"gerne :"<<m_audioType;
        qCDebug(mediaPlayer)<<"image :"<<m_audioImg;

    });

    //

}

bool AudioPlayer::getPlayingState() const
{
    return m_mediaPlayer->isPlaying();
}

qint64 AudioPlayer::getPosition() const
{
    return m_mediaPlayer->position();
}

qint64 AudioPlayer::getDuration() const
{
    return m_mediaPlayer->duration();
}

bool AudioPlayer::getMuteState() const
{
    return m_audioOutput->isMuted();
}

float AudioPlayer::getVolume() const
{
    return m_audioOutput->volume();
}

QString AudioPlayer::getAudioTitle() const
{
    return m_audioTitle;
}

QString AudioPlayer::getAudioAuthor() const
{
    return m_audioAuthor;
}

QString AudioPlayer::getAudioAlbum() const
{
    return m_audioAlbum;
}

QString AudioPlayer::getAudioType() const
{
    return m_audioType;
}

QString AudioPlayer::getAudioImg() const
{
    return m_imgUrl;
}

QString AudioPlayer::getErrorString() const
{
    return m_errorString;
}

LocalPlaylist *AudioPlayer::getLocalPlaylist() const
{
    return m_localPlaylist;
}

bool AudioPlayer::getCanGoNext() const
{
    return m_active->conGoNext();
}

bool AudioPlayer::getCanGoPrev() const
{
    return m_active->canGoPrevious();

}

void AudioPlayer::setPosition(qint64 position_ms)
{
    if(position_ms < 0 || position_ms>getDuration())
    {
        qCWarning(mediaPlayer)<<"Invalid Position: "
                               <<position_ms
                               <<" - duration : "
                               <<getDuration();
        return ;
    }
    return m_mediaPlayer->setPosition(position_ms);
}

void AudioPlayer::setMuteState(bool mute_state)
{
    m_audioOutput->setMuted(mute_state);

}

void AudioPlayer::setVolume(float volume_level)
{
    m_audioOutput->setVolume(qBound(0.0f,volume_level ,1.0f));
}

void AudioPlayer::playPause()
{
    if(getPlayingState())
    {
        m_playRequested=true;
        m_mediaPlayer->pause();

    }
    else{

        m_playRequested=false;

        m_mediaPlayer->play();
    }
}

void AudioPlayer::stop()
{
    m_active->stopped();
    m_playRequested=false;
    m_mediaPlayer->stop();
}

void AudioPlayer::next()
{
    m_active->next();

}

void AudioPlayer::previous()
{
    m_active->previous();
}

QString AudioPlayer::formateTime(qint64 ms) const
{
    int total_seconds=ms/1000;
    int hrs=total_seconds/3600;
    int min=(total_seconds%3600)/60;
    int seconds=total_seconds%60;

    if(hrs>0){

        return QString("%1:%2:%3")
            .arg(hrs,2,10,QChar('0'))
            .arg(min,2,10,QChar('0'))
            .arg(seconds,2,10,QChar('0'));
    }
    else {

        return QString("%1:%2")
            .arg(min,2,10,QChar('0'))
            .arg(seconds,2,10,QChar('0'));
    }

}

void AudioPlayer::addSource(PlaybackSource *source)
{
  //1.connect loadReq with Src load
    connect(source,&PlaybackSource::loadRequested,this ,
          [this,source](const QUrl &url ,PlaybackSource::Start start )
          {
      load(source ,url,start);
  });

  connect(source,&PlaybackSource::stopRequested,this,[this](){m_mediaPlayer->stop();});

    connect(source,&PlaybackSource::errorOccurred,this,&AudioPlayer::showErr);
  connect(source ,&PlaybackSource::navigationChanged,this,[this,source]{
        if(source==m_active){
        emit navigationChanged();
        }
    });
}

///source ask to play URL , becomes the active one
/// Switch to new audio source ,clear any old data of old audio source
/// load new URL  --->stop old track
/// play Now,Wait,Keep
void AudioPlayer::load(PlaybackSource *source, const QUrl &url, PlaybackSource::Start start)
{
    if(source!=m_active){
        PlaybackSource*oldSrc=m_active;
        m_active=source;
        oldSrc->deactivate();
        emit sourceChanged();
    }
    clearMediaMetaDate();
    m_mediaPlayer->stop();
    if(m_mediaPlayer->source()==url)
    {
        m_mediaPlayer->setSource(url);

    }
    m_mediaPlayer->setSource(url);

    switch (start) {
    case PlaybackSource::Start::Now:
        m_playRequested=true;
        break;
     case PlaybackSource::Start::Wait:
        m_playRequested=true;
         break;
     case PlaybackSource::Start::KeepUserChoise:

         break  ;

    default:
        break;

    }
}

void AudioPlayer::showErr(const QString &message)
{

    m_errorString=message;
    emit errorOccurred();
}

void AudioPlayer::clearMediaMetaDate()
{

    m_audioTitle.clear();
    m_audioAlbum.clear();
    m_audioAuthor.clear();
    m_audioType.clear();
    // m_audioImg.clear();
    emit metaDataChanged();
}
