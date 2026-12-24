import QtQuick

pragma ComponentBehavior: Bound
Rectangle{

    id:bottomBar
    property int msize: 60
    implicitWidth:msize*10
    implicitHeight:msize
    gradient: Gradient {
        GradientStop { position: 0.0; color: "#B3B9A0B0" }   // lighter top
        GradientStop { position: 0.5; color: "#999080A9" }   // your original, 60%
        GradientStop { position: 1.0; color: "#99796676" }   // darker bottom
    }
    radius:msize
    visible:true
    property bool homepage: false
    property bool electricty: false
    property bool layers: false
    property bool camera: false
    property bool setting:false
    property int curIndex:0
    signal tabChosen(int index)

    Row{
        id:tabRow
        anchors.fill:parent
        spacing:bottomBar.msize/6



        Repeater {
              model: [
                  { icon: "icons/livingroom.svg", name: "Living Room" },
                  { icon: "icons/bedroom2.svg",    name: "bedroom"    },
                  { icon: "icons/dining.svg",    name: "dining"     },
                  { icon: "icons/kitchen.svg",    name: "Kitchen"    },
                  { icon: "icons/gaming.svg",    name: "gaming"     }

              ]
        Icon{
            required property var modelData
            required property int index

                anchors.verticalCenter: parent.verticalCenter
                source: modelData.icon
                size:bottomBar.msize/1.7

                checked: bottomBar.curIndex === index
                onClicked:{
                    console.log(modelData.name," pressed")
                     // bottomBar.curIndex = index
                     bottomBar.tabChosen(index)
                }
        }
        }

                    Icon{
                        anchors.verticalCenter: parent.verticalCenter

                        source:"icons/down.svg"
                        size:bottomBar.msize/2.5
                        mindex:6
                        checked: bottomBar.curIndex === mindex
                        onClicked:{
                            console.log("home pressed")
                            // onClicked: bottomBar.curIndex = mindex
                        }


        }


    }

    ////////////////////////
    component Icon:Item {
        id: root

        property string text: ""
        property alias source: img.source   // image on the right (optional)
        property bool checked: false
        property real radiusValue: root.size
        property color textColor: "white"
        property color checkedColor: Qt.rgba(1, 1, 1, 0.20)
        property real size:32
        property int mindex

        signal clicked()

        implicitHeight: root.size*1.49
        implicitWidth: root.size*2.7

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



}
