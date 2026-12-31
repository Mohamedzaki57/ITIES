import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
//muting +volume slider +volume level


RowLayout {
    id:volumeControl
    required property AudioPlayer player
    spacing:Theme.dp(1)
    IconButton{
        size:Theme.muteIconSize
        source:Theme.icon(
                   (volumeControl.player.muted )
                   ?"mute"
                   :(volumeControl.player.volume===0)
                   ?"low"
                   :(volumeControl.player.volume>=50)
                   ?"volumeup"
                   :"low")
        onClicked:{
            volumeControl.player.muted=!volumeControl.player.muted
        }
    }
    Slider{
        Layout.fillWidth:true
        from:0
        to:1
        value:volumeControl.player.volume
        onMoved:{
            volumeControl.player.volume=value
        }


    }
    Text{
        Layout.preferredWidth:Theme.dp(40)
        font.pixelSize:Theme.dp(15)
        color:Theme.textColor
        text:qsTr(Math.round(volumeControl.player.volume*100))+"%"
    }
}
