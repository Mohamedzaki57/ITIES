import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
import QtQuick.VirtualKeyboard
import MediaPlayer


ApplicationWindow {
    id: window
    width: 800
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")
    color:Theme.background
    Material.accent:Theme.accent
    AudioPlayer{
        id:media_player
    }

    Binding{
        target:Theme
        property:"scaleFactor"
        value:Math.min(window.width/800 ,window.height/480)
    }
    ColumnLayout{
        anchors.fill:parent
        anchors.margins:Theme.dp(10)
        Text{
            text:qsTr("Media Player")
            font.bold:true
            font.pixelSize:Theme.dp(30)
            color:Theme.textColor
            Layout.alignment:Qt.AlignHCenter
            Layout.topMargin:Theme.dp(5)
        }
        NowPlaying{
            player:media_player
            Layout.alignment:Qt.AlignHCenter
        }
        ProgressRow{
            player:media_player
            Layout.leftMargin:Theme.dp(20)
            Layout.rightMargin:Theme.dp(20)
        }

        ControlBar{
            player:media_player
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.buttonSize
            Layout.leftMargin:Theme.dp(20)
            Layout.rightMargin:Theme.dp(20)
        }
    }

    //

}
