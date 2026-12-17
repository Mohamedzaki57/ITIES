import QtQuick
// import QtQuick.Layouts

Item {

    id: theHome
    property int gap: 800
    width:gap*1.78
    height:gap
 visible:true




Item{

    id:myitem
    anchors.centerIn:parent
    width:(theHome.gap *1.78)
    height:theHome.gap
    anchors.margins:theHome.gap/10

    Row{

        anchors.fill:myitem
        anchors.leftMargin:theHome.gap/6
        anchors.margins:theHome.gap/20
        spacing:theHome.gap/40

        LeftBar{
            id:leftbar
            anchors.left:myitem.left
            anchors.verticalCenter:myitem.verticalCenter



            msize:theHome.gap/11
        }

        Column{
            id:centcolm
            anchors.top:myitem.top
            anchors.left:leftbar.right
            anchors.margins:theHome.gap/30
            // anchors.margin:theHome.gap/2
            spacing:theHome.gap/45

            TopBar{




                msize:theHome.gap/10

            }
            CenRec{



               msize:theHome.gap/10
            }

            BottomBar{


             anchors.horizontalCenter:centcolm.horizontalCenter

                msize:theHome.gap/11
            }

        }


    }
}

}

