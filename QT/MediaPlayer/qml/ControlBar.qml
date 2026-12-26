import QtQuick

Item {

    id:controlBar
    required property AudioPlayer player
    readonly property real tranportShift:Theme.dp(40)
    readonly property real volumeGap:Theme.dp(40)
    //
    readonly property real volumeWidth:
        (width-transport.width)/2+tranportShift-volumeGap

        TransportControls{

              id:transport
              anchors.centerIn:parent
              anchors.horizontalCenterOffset:-controlBar.tranportShift
              player:controlBar.player

        }
        VolumeControl{
            anchors.right:parent.right
            anchors.verticalCenter:parent.verticalCenter
            width:Math.min(controlBar.volumeWidth,Theme.dp(350))
            player:controlBar.player
        }
}
