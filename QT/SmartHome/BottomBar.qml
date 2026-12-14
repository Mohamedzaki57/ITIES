import QtQuick

pragma ComponentBehavior: Bound
Rectangle{

    id:bottomBar
    property int msize: 60
    implicitWidth:msize*8
    implicitHeight:msize
    color:"#99808080"


    radius:msize
    visible:true
    property bool living: false
    property bool bedroom: false
    property bool kitchen: false
    property bool dining: false
    property bool playroom:false

    component Icon:Rectangle {

        property real size: bottomBar.msize
        width:size
        height:size


    }


    Row{

        anchors.left:parent.left
        anchors.margins:bottomBar.msize/3

        anchors.verticalCenter:parent.verticalCenter
        spacing:bottomBar.msize/4

        Icon{

            anchors.verticalCenter:parent.verticalCenter
            color:living ?"#ff808080" :"#99808080"

            Text {

                text: qsTr("Living ")
            }
        }

        Icon{

            anchors.verticalCenter:parent.verticalCenter
            color:bedroom ?"#ff808080" :"#99808080"

            Text {

                text: qsTr("bedroom ")
            }
        }

        Icon{

            anchors.verticalCenter:parent.verticalCenter
            color:kitchen ?"#ff808080" :"#99808080"

            Text {

                text: qsTr("kitchen")
            }
        }

        Icon{

            anchors.verticalCenter:parent.verticalCenter
            color:dining ?"#ff808080" :"#99808080"

            Text {

                text: qsTr("dining")
            }
        }

        Icon{

            anchors.verticalCenter:parent.verticalCenter
            color:playroom ?"#ff808080" :"#99808080"

            Text {

                text: qsTr("playing")
            }
        }

    }


}
