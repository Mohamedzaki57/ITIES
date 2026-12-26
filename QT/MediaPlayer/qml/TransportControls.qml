import QtQuick 2.15
import QtQuick.Layouts

 RowLayout{
     id:transport

     required property AudioPlayer player
     spacing:Theme.dp(15)
     IconButton{
         source:Theme.icon(transport.player.playing ? "pause" : "play")
         onClicked:{
                 transport.player.playPause()


         }
     }

     IconButton{
          source:Theme.icon("stop")
         onClicked:{
                 transport.player.stop()


         }
     }
}
