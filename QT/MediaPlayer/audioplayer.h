#ifndef AUDIOPLAYER_H
#define AUDIOPLAYER_H

#include <QObject>
#include <QQmlEngine>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QLoggingCategory>
#include <QMediaMetaData>
#include<QImage>
#include "localplaylist.h"
Q_DECLARE_LOGGING_CATEGORY(mediaPlayer);

class AudioPlayer : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(bool playing READ getPlayingState NOTIFY playingStateChanged FINAL)
    Q_PROPERTY(qint64 position READ getPosition WRITE setPosition  NOTIFY positionChanged FINAL)
    Q_PROPERTY(qint64 duration READ getDuration NOTIFY durationChanged FINAL)

    Q_PROPERTY(bool muted READ getMuteState WRITE setMuteState NOTIFY muteStateChanged FINAL)
    Q_PROPERTY(float  volume  READ getVolume  WRITE setVolume  NOTIFY volumeChanged FINAL)

    //Audio MetaDate
    Q_PROPERTY(QString audioTitle READ getAudioTitle   NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioAuthor READ getAudioAuthor   NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioAlbum READ getAudioAlbum   NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioType READ getAudioType   NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString audioImg READ getAudioImg NOTIFY metaDataChanged FINAL)
    Q_PROPERTY(QString errorString READ getErrorString   NOTIFY errorOccurred FINAL)
    //
    Q_PROPERTY(LocalPlaylist* local READ getLocalPlaylist CONSTANT)
    Q_PROPERTY(bool canGoNext READ getCanGoNext  NOTIFY navigationChanged );
    Q_PROPERTY(bool canGoPrev READ getCanGoPrev NOTIFY navigationChanged );

public:
    explicit AudioPlayer(QObject *parent = nullptr);

    bool getPlayingState() const;
    qint64 getPosition() const;
    qint64 getDuration() const;
    bool getMuteState() const;
    float getVolume() const;
    QString getAudioTitle() const;
    QString getAudioAuthor() const;
    QString getAudioAlbum() const;
    QString getAudioType() const;
    QString getAudioImg() const;

    QString getErrorString() const;
    LocalPlaylist *getLocalPlaylist()const;
    bool getCanGoNext() const;
    bool getGetGoPrev()const;
    ////////setters
    void setPosition(qint64 position_ms);
    void setMuteState(bool mute_state);
    void setVolume(float volume_level);
    //////control
    Q_INVOKABLE void playPause();
    Q_INVOKABLE void stop();
    Q_INVOKABLE void next();
    Q_INVOKABLE void previous();

    Q_INVOKABLE QString formateTime(qint64 ms)const;


signals:
    void playingStateChanged();
    void positionChanged();
    void durationChanged();
    void muteStateChanged();
    void volumeChanged();
    void metaDataChanged();
    void errorOccurred();
    void sourceChanged();
    void navigationChanged();

private:
    QMediaPlayer* m_mediaPlayer;
    QAudioOutput* m_audioOutput;
    QImage m_audioImg;
    LocalPlaylist* m_localPlaylist;
    PlaybackSource *m_active;
    bool m_playRequested=false;
    QString m_audioTitle,m_audioAuthor ,m_audioAlbum,m_audioType, m_errorString,m_imgUrl;

    //helper functions
    void addSource(PlaybackSource* source);
    void load(PlaybackSource* source, const QUrl &url ,PlaybackSource::Start start);
    void showErr(const QString &message);
    void clearMediaMetaDate();
};
#endif // AUDIOPLAYER_H
