import QtQuick
import QtQuick.Controls.Basic


ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Hello World")

    Text{
        id:texttemp
        font.pixelSize:35
        font.weight:Font.DemiBold
        anchors.left:parent.left
        anchors.horizontalCenter:parent.horizontalCenter
    }

    TextField{

            id:fieldtemp
            font.pixelSize:35
            font.weight:Font.DemiBold
            anchors.left:parent.right
            anchors.horizontalCenter:parent.horizontalCenter
            text:".."

    }
}
