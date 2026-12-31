import QtQuick 2.15
import QtQuick.Layouts

 RowLayout{
     id:transport

     required property AudioPlayer player
     spacing:Theme.dp(10)

     IconButton{
          rotation:180

          source:Theme.icon("next")
          enabled:transport.player.canGoPrev
          onClicked:{
               transport.player.previous();
          }
     }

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

     IconButton{
          source:Theme.icon("next")
          enabled:transport.player.canGoNext
          onClicked:{
               transport.player.next();
          }
     }

     Item{
          Layout.preferredWidth:Theme.dp(60)
          Layout.preferredHeight:Theme.dp(30)
     }

}
