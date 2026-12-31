import QtQuick
import QtQuick.Layouts
RowLayout {

    id:nowPlaying
    required property AudioPlayer player
    spacing:Theme.dp(15)
    Image{
        source:(nowPlaying.player.audioImg)!==""
               ?nowPlaying.player.audioImg:Theme.icon("media")

        Layout.preferredWidth:Theme.iconSize
        Layout.preferredHeight:Theme.iconSize
        sourceSize.height:Theme.iconSize
        sourceSize.width:Theme.iconSize
    }
    /**/

    ColumnLayout{
        Layout.maximumWidth:nowPlaying.Window.width*0.5

        Text{
            Layout.fillWidth:true
            text:qsTr(nowPlaying.player.audioTitle)
            font.bold:true
            font.pixelSize:Theme.dp(20)
            wrapMode:Text.Wrap
            color:Theme.textColor
            visible:text!==""


        }

        Text{
            Layout.fillWidth:true
            text:qsTr(nowPlaying.player.audioAuthor)
            font.weight:Font.DemiBold
            font.pixelSize:Theme.dp(18)
            wrapMode:Text.Wrap
            color:Theme.textColor
            visible:text!==""


        }
        Text{
            Layout.fillWidth:true
            text:qsTr(nowPlaying.player.audioAlbum)
            font.weight:Font.DemiBold
            font.pixelSize:Theme.dp(18)
            wrapMode:Text.Wrap
            color:Theme.textColor
            visible:text!==""


        }

        Text{
            Layout.fillWidth:true
            text:qsTr(nowPlaying.player.audioType)
            font.weight:Font.DemiBold
            font.pixelSize:Theme.dp(18)
            wrapMode:Text.Wrap
            color:Theme.textColor
            visible:text!==""


        }
    }
}
