import QtQuick

pragma ComponentBehavior: Bound
Rectangle{

    id:cenRec
    property int msize: 60
    width:msize*8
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

        property real size: cenRec.msize/2
        width:size
        height:size
        sourceSize.width:size
        sourceSize.height:size
        fillMode:Image.PreserveAspectFit


    }


    Row{

        anchors.left:parent.left
        anchors.margins:cenRec.msize/3

        anchors.verticalCenter:parent.verticalCenter
        spacing:cenRec.msize/2

    }


}
