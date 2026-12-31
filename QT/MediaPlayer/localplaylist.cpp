#include "localplaylist.h"
#include<QDir>
LocalPlaylist::LocalPlaylist(QObject *parent)
    : PlaybackSource{parent}
{}

QStringList LocalPlaylist::getFiles() const
{
    return m_files;

}

int LocalPlaylist::getIndex() const
{
    return m_index;
}

//folder_url : "file:///home/user/.."
//localFolderPath:/home/user/..
void LocalPlaylist::loadFolder(const QString &folder_url)
{
    const QString localFolderPath=QUrl(folder_url).toLocalFile();
    qCDebug(mediaPlayer)<<"loadFolder: "<<folder_url<<"-->"<<localFolderPath;
    QDir dir(localFolderPath);
    if(!dir.exists()){
        const QString message=QString("Folder does not exit : %1").arg(localFolderPath);
        qCWarning(mediaPlayer)<<message;
        emit errorOccurred(message);
        return;
    }

    //Audio files formats or filters
    const QStringList filters={"*.mp3","*.wav","*.m4a","*.acc","*.ogg","*.opus"
                                 ,"*.flac","*.amr"};
    const QFileInfoList filteredAufioFiles=dir.entryInfoList(filters,QDir::Files);
    if(filteredAufioFiles.isEmpty()){
        const QString message=QString("No Audio Files found in  : %1").arg(localFolderPath);
        qCWarning(mediaPlayer)<<message;
        emit errorOccurred(message);
        return;
    }

    m_files.clear();
    for(const QFileInfo &file:filteredAufioFiles)
    {
        m_files<<file.absoluteFilePath();
    }
    // m_brokenInRow=0;
    // m_skipTimer->stop();
    emit errorOccurred(QString());
    emit filesChanged();
    emit navigationChanged();
    qCInfo(mediaPlayer)<<"Loaded "<<m_files.size()<<"audio files from "<<localFolderPath;
    moveTo(0,Start::Wait);


}

void LocalPlaylist::next()
{
    if(m_files.isEmpty()){
        qCWarning(mediaPlayer)<<"next(): Playlist is Empty";
        emit errorOccurred(QString("Playlist is Empty"));
        return;
    }

    int nextIndex=(m_index+1)%m_files.size();
    qCInfo(mediaPlayer)<<"next(): track "<<m_index<<"-->"<<nextIndex<<m_files[nextIndex];
    moveTo(nextIndex,Start::KeepUserChoise);
}
void LocalPlaylist::previous()
{
    if(m_files.isEmpty()){
        qCWarning(mediaPlayer)<<"previous(): Playlist is Empty";
        emit errorOccurred(QString("Playlist is Empty"));
        return;
    }

    int prevIndex=(m_index-1+m_files.size())%m_files.size();
    qCInfo(mediaPlayer)<<"previous(): track "<<m_index<<"-->"<<prevIndex<<m_files[prevIndex];
    moveTo(prevIndex,Start::KeepUserChoise);

}

bool LocalPlaylist::conGoNext() const
{
    return !m_files.isEmpty();
}

bool LocalPlaylist::canGoPrevious() const
{
    return !m_files.isEmpty();

}

void LocalPlaylist::mediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    if(status==QMediaPlayer::EndOfMedia)
    {
        next();
    }
}

QString LocalPlaylist::fallbackTitle() const
{
    if(m_index<0 || m_index>=m_files.size()){
        return QString();
    }
    return QFileInfo(m_files[m_index]).completeBaseName();
}

void LocalPlaylist::moveTo(int index, Start start)
{
    m_index=index;
    emit indexChanged();
    emit loadRequested(QUrl::fromLocalFile(m_files[m_index]),start);

}


