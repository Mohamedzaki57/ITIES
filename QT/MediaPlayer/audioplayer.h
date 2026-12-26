#ifndef AUDIOPLAYER_H
#define AUDIOPLAYER_H

#include <QObject>
#include <QQmlEngine>
#include <QMediaPlayer>
#include <QAudioOutput>
#include <QLoggingCategory>
#include <QMediaMetaData>
#include<QImage>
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
    ////////setters
    void setPosition(qint64 position_ms);
    void setMuteState(bool mute_state);
    void setVolume(float volume_level);
    //////control
    Q_INVOKABLE void playPause();
    Q_INVOKABLE void stop();
    Q_INVOKABLE QString formateTime(qint64 ms)const;


signals:
    void playingStateChanged();
    void positionChanged();
    void durationChanged();
    void muteStateChanged();
    void volumeChanged();
    void metaDataChanged();
    void errorOccurred();


private:
    QMediaPlayer* m_mediaPlayer;
    QAudioOutput* m_audioOutput;
    QImage m_audioImg;
    QString m_imgUrl;
    QString m_audioTitle,m_audioAuthor ,m_audioAlbum,m_audioType, m_errorString;
};
#endif // AUDIOPLAYER_H
