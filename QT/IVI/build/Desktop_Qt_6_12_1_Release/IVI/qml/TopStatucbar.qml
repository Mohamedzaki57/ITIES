import QtQuick
import QtQuick.Layouts
Rectangle {

    id:root
    implicitWidth:Theme.dp(1200)
    implicitHeight:Theme.dp(72)
    radius:Theme.dp(height/2)

    gradient:Gradient{
        orientation:Gradient.Horizontal
        GradientStop{
            position:0.0
            color:Theme.bartop
        }
        GradientStop{
            position:0.35
            color:Theme.barcen
        }
        GradientStop{
            position:1.0
            color:Theme.barbot
        }
    }

    signal itemClicked(string massage)
    border.color:Theme.borders
    border.width:Theme.dp(2)

    property bool bluetoothOn:true
    property bool bluetoothConnected:true
    property bool wifiOn:false
    property int wifiStrength:3
    property int volume:50
    property bool muted:false

    component Icon:Image{
        property real size:Theme.dp(28)
        width:size
        height:size
        sourceSize.height:size
        sourceSize.width:size
        fillMode:Image.PreserveAspectFit
    }

    Row{
        anchors.left:parent.left
        anchors.leftMargin:Theme.dp(15)
        anchors.verticalCenter:parent.verticalCenter
        spacing:Theme.dp(20)

        //bluetooth
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            source:!root.bluetoothOn ?"../icons/bluetooth_off.svg"
                  :root.bluetoothConnected ?"../icons/bluetoothconnected.svg"
                  :"../icons/bluetooth_on.svg"

            opacity :btTap.pressed?0.5:1.0
            TapHandler{
                id:btTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:{
                    root.bluetoothConnected=!root.bluetoothConnected
                    root.itemClicked("Bluetooth"+(root.bluetoothOn?"ON":"OFF"))
                }

            }
        }

        ///////wifi
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            size:Theme.dp(35)
            source:(!root.wifiOn|| root.wifiStrength===0)
                  ?"../icons/wifi_off.svg"
                  :"../icons/wifi_"+root.wifiStrength+".svg"

            opacity :wifiTap.pressed?0.5:1.0
            TapHandler{
                id:wifiTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:{
                    root.wifiOn=!root.wifiOn
                    root.itemClicked("Wifi"+(root.wifiOn?"ON":"OFF"))
                }

            }
        }

        //////volume
        Row{
             anchors.verticalCenter:parent.verticalCenter
             spacing:Theme.dp(7)
             opacity :mutingTap.pressed?0.5:1.0

             Icon{
                 anchors.verticalCenter:parent.verticalCenter
                 source:(root.muted || root.volume===0)?"../icons/volume_mute.svg"
                       :(root.volume<50) ?"../icons/volume_down.svg"
                        :"../icons/volume_up.svg"
                 size:Theme.dp(30)

             }
             Text{
                 anchors.verticalCenter:parent.verticalCenter
                 text:qsTr(root.muted?"Mute":root.volume)
                 color:root.muted?Theme.offColor:Theme.textColor
                 font.pixelSize:Theme.dp(20)

             }

             TapHandler{
                 id:mutingTap
                 gesturePolicy:TapHandler.ReleaseWithinBounds
                 onTapped:{
                     root.muted=!root.muted
                     root.itemClicked(root.muted?"Volume Muted":"Volume: "+root.volume)
                 }
               }
        }
    }

    Text{
        id:clock
        anchors.centerIn:parent
        color:Theme.textColor
        font.pixelSize:Theme.dp(30)
        font.weight:Font.DemiBold
        text:qsTr(Qt.formatTime(new Date, "h:mm:ss AP"))
        Timer{
            interval:1000
            running:true
            repeat:true
            onTriggered:{
                clock.text=qsTr(Qt.formatTime(new Date,"h:mm:ss AP"))
            }
        }
    }


    Row{
        anchors.right:parent.right
        anchors.rightMargin:Theme.dp(15)
        anchors.verticalCenter:parent.verticalCenter
        spacing:Theme.dp(14)
        opacity:profileTap.pressed?0.5:1.0
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            size:Theme.dp(35)
            source:"../icons/account.svg"

        }

        Text{
            anchors.verticalCenter:parent.verticalCenter
            text:qsTr("Driver")
            color:Theme.textColor
            font.pixelSize:Theme.dp(25)

        }
        Icon{
            anchors.verticalCenter:parent.verticalCenter
            source:"../icons/call.svg"
            size:Theme.dp(30)
        }
        TapHandler{
            id:profileTap
            gesturePolicy:TapHandler.ReleaseWithinBounds
            onTapped:{

                root.itemClicked("Driver profile Cliked")
            }
          }
    }

}
