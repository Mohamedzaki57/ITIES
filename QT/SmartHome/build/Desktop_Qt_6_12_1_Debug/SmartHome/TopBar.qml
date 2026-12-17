import QtQuick
import QtQuick.Controls
pragma ComponentBehavior: Bound
Rectangle{

    id:topBar
    property int msize: 60
    implicitWidth:msize*14
    implicitHeight:msize
    color:"#99808080"

    radius:msize
    visible:true
    property bool homepage: false
    property bool electricty: false
    property bool layers: false
    property bool camera: false
    property bool setting:false


    Row{

        anchors.fill:parent
        spacing:topBar.msize/7
        leftPadding: topBar.msize/7
        rightPadding: topBar.msize/3

        Icon{
            id: homeIcon


                anchors.verticalCenter: parent.verticalCenter
                source: "icons/home.svg"
                size:topBar.msize/1.7
                onClicked:{
                    console.log("home pressed")
                }


        }

        TxtF{
            anchors.verticalCenter: parent.verticalCenter
            width:topBar.msize*6
            height:topBar.msize
            fieldRadius:topBar.msize/2

        }



        Icon{
            anchors.verticalCenter: parent.verticalCenter

            source:"icons/light.svg"
            size:topBar.msize/1.7
            onClicked:{
                console.log("light pressed")
            }
        }
        Icon{
            anchors.verticalCenter: parent.verticalCenter

            source:"icons/layers.svg"
            size:topBar.msize/1.7
            onClicked:{
                console.log("layers pressed")
            }
        }
        Icon{
            anchors.verticalCenter: parent.verticalCenter

            source:"icons/home.svg"
            size:topBar.msize/1.7
            onClicked:{
                console.log("home pressed")
            }
        }
        Icon{
            anchors.verticalCenter: parent.verticalCenter

            source:"icons/setting.svg"
            size:topBar.msize/1.7
            onClicked:{
                console.log("home pressed")
            }
        }
        Icon{
            anchors.verticalCenter: parent.verticalCenter

            source:"icons/down.svg"
            size:topBar.msize/1.7
            onClicked:{
                console.log("home pressed")
            }
    }


}
    /////////icon////////////////////////
    component Icon:Item {
        id: root

        property string text: ""
        property alias source: img.source   // image on the right (optional)
        property bool checked: false
        property real radiusValue: root.size/1.1
        property color textColor: "black"
        property color checkedColor: Qt.rgba(1, 1, 1, 0.20)
        property real size:32
        property int mindex

        signal clicked()

        implicitHeight: root.size*2.2
        implicitWidth: root.size*1.69

        Rectangle {
            anchors.fill: parent
            radius: root.radiusValue

            color: tap.pressed       ? Qt.rgba(0, 0, 0, 0.25)
                 : root.checked      ? root.checkedColor
                 : hover.hovered     ? Qt.rgba(1, 1, 1, 0.10)
                 :                     "transparent"

            Behavior on color { ColorAnimation { duration: 120 } }

            Row {
                id: content
                anchors.centerIn: parent
                spacing: 8

                Text {
                    text: root.text
                    color: root.textColor
                    font.bold: root.checked
                    anchors.verticalCenter: parent.verticalCenter
                }

                Image {
                    id: img
                    visible: img.source !== ""
                    width: root.size
                    height: root.size
                    sourceSize: Qt.size(width, height)
                    fillMode: Image.PreserveAspectFit
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
            TapHandler { id: tap; onTapped: root.clicked() }
        }
    }


    /////////////////////////////tct field/////////////////
     component  TxtF:TextField {
        id: control

    // Properties you can set from outside
    property int fieldRadius: 8
    property color fieldColor: "#66808080"
    property color borderColor: "#999999"
    property int borderWidth: 1

    implicitWidth: 200
    implicitHeight: 40

    placeholderText: "Type here..."
    leftPadding: 12
    verticalAlignment: TextInput.AlignVCenter

    background: Rectangle {
        radius: control.fieldRadius
        color: control.fieldColor
        border.color: control.activeFocus ? "#021222" : control.borderColor
        border.width: control.borderWidth
    }

    onAccepted: {
         console.log("Enter pressed:", text)
         // do your action here
         text = ""          // optional: clear the field
         focus = false      // optional: remove focus
     }
}

}
