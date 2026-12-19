import QtQuick
import QtQuick.Layouts

Item {

    id: theHome
    property int gap: 800
    width:gap*1.78
    height:gap
 visible:true

property int curRoom: 0


Item{

    id:myitem
    anchors.centerIn:parent
    width:(theHome.gap *1.78)
    height:theHome.gap
    anchors.margins:theHome.gap/10

    Row{

        id:mainrow
        anchors.fill:myitem
        anchors.leftMargin:theHome.gap/6
        anchors.margins:theHome.gap/20
        spacing:theHome.gap/40

        LeftBar{
            id:leftbar
            anchors.left:mainrow.left
            anchors.verticalCenter:mainrow.verticalCenter



            msize:theHome.gap/11
        }

        Column{
            id:centcolm
            anchors.top:mainrow.top
            anchors.left:leftbar.right
            anchors.margins:theHome.gap/40
            //anchors.margins:theHome.gap/2
            spacing:theHome.gap/45

            TopBar{




                msize:theHome.gap/10

            }
            CenRec{
                 id:cenrec


               msize:theHome.gap/10
               curRoom: theHome.curRoom
               onRoomSelected: (i) => theHome.curRoom = i
            }

            BottomBar{

               id:bottombar
             anchors.horizontalCenter:centcolm.horizontalCenter
             curIndex: theHome.curRoom
             onTabChosen: (i) => theHome.curRoom = i
                msize:theHome.gap/11
            }

        }


    }
}

}

