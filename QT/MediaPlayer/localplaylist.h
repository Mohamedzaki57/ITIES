#ifndef LOCALPLAYLIST_H
#define LOCALPLAYLIST_H

#include <QObject>
#include <QQmlEngine>
#include "playbacksource.h"
class LocalPlaylist : public PlaybackSource
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Use player.local")

    Q_PROPERTY(QStringList files READ getFiles NOTIFY filesChanged FINAL)
    Q_PROPERTY(int index READ getIndex NOTIFY indexChanged FINAL)
public:
    explicit LocalPlaylist(QObject *parent = nullptr);
//==== getters =====
    QStringList getFiles() const;
    int getIndex() const;
// ==================
    // come from QML Folder Dialog : "file:///home/....."
    Q_INVOKABLE void loadFolder(const QString &folder_url);

//======Override=======
    void next() override;
    void previous() override;
    bool conGoNext() const override;
    bool canGoPrevious() const override;
    void mediaStatusChanged(QMediaPlayer::MediaStatus status) override;
    QString fallbackTitle() const override;


signals:
    void filesChanged();
    void indexChanged();

    // PlaybackSource interface

private:
    QStringList m_files;
    int m_index=-1;
    void moveTo(int index ,Start start);


    // PlaybackSource interface

};

#endif // LOCALPLAYLIST_H
