import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.VirtualKeyboard
import IVI
ApplicationWindow {
    id: window
    width: 1600
    height: 900
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")
    color:Theme.background


    Binding{
        target:Theme
        property:"scaleFactor"
        value:Math.min(window.width/1600 ,window.height/900)
    }
    IVIHome{

    }

}
