import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
//muting +volume slider +volume level
RowLayout {
    id:volumeControl
    required property AudioPlayer player
    spacing:Theme.dp()
    IconButton{
        size:Theme.muteIconSize
        source:Theme.icon(
                   (volumeControl.player.muted )
                   ?"volume_mute"
                   :(volumeControl.player.volume===0)
                   ?"volume_off"
                   :(volumeControl.player.volume>=50)
                   ?"volume_up"
                   :"volume_down")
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
