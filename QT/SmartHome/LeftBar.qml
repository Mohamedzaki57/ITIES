import QtQuick

pragma ComponentBehavior: Bound
Rectangle{

    id:leftBar
    property int msize: 60
    width:msize
    height:msize*8

    gradient:Gradient{
        orientation:Gradient.Horizontal
        GradientStop{position:0.0
            color:"#66808080"}
        GradientStop{position:0.5
            color:"#99808080"}
        GradientStop{position:1.0
            color:"#66808080"}
    }

    radius:msize
    visible:true
    property bool homepage: false
    property bool electricty: false
    property bool layers: false
    property bool camera: false
    property bool setting:false

    component Icon:Image {

        property real size: leftBar.msize/2
        width:size
        height:size
        sourceSize.width:size
        sourceSize.height:size
        fillMode:Image.PreserveAspectFit


    }

    Column{

        anchors.left:parent.left
        anchors.margins:leftBar.msize/3
        anchors.topMargin:leftBar.msize/2
        anchors.horizontalCenter:parent.horizontalCenter
        spacing:leftBar.msize/2

        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/home.svg"
        }
        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/light.svg"
        }
        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/layers.svg"
        }
        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/home.svg"
        }
        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/setting.svg"
        }
        Icon{
            anchors.horizontalCenter:parent.horizontalCenter

            source:"icons/down.svg"
        }
    }


}
