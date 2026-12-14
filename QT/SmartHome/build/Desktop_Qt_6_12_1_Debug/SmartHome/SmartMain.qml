import QtQuick
import QtQuick.Layouts

Item {

    id: theHome
    property int gap: 800
    width:gap*1.6
    height:gap
 visible:true




Item{

    id:myitem
    anchors.centerIn:parent
    width:(theHome.gap *1.6)/2
    height:theHome.gap/2
    anchors.margins:theHome.gap/10
    Row{

        anchors.fill:parent
        anchors.margins:10
        spacing:20

        LeftBar{
            id:leftbar
            anchors.left:parent.left
            anchors.verticalCenter:parent.verticalCenter

            anchors.margins:10

            msize:theHome.gap/20
        }

        ColumnLayout{
            anchors.top:myitem.top
            anchors.left:leftbar.right

            anchors.margins:theHome.gap/40
            spacing:20

            TopBar{

                 Layout.alignment:Qt.AlignTop

                msize:theHome.gap/15

            }
            CenRec{


                Layout.alignment:Qt.AlignVCenter

               msize:theHome.gap/15
            }

            BottomBar{

                Layout.alignment:Qt.AlignBottom


                msize:theHome.gap/15
            }

        }


    }
}

}

