import QtQuick

pragma ComponentBehavior: Bound
Rectangle{

    id:leftBar
    property int msize: 60
    implicitWidth:msize
    implicitHeight:msize*9.5
    gradient: Gradient {
        orientation: Gradient.Horizontal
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

    Column{
        id:tabcol
        anchors.left:parent.left
        anchors.top:parent.top
        topPadding:leftBar.msize/14
        anchors.verticalCenter: parent.verticalCenter
        spacing:leftBar.msize/8

        property int currentIndex:0

        Repeater {
              model: [
                  { icon: "icons/home.svg", name: "HOME" },
                  { icon: "icons/layers2.svg",    name: "layers"    },
                  { icon: "icons/electricity.svg",    name: "electricity"  },
                  { icon: "icons/security-camera.svg",    name: "Camera"    },
                  { icon: "icons/notification.svg",    name: "notification"  },
                  { icon: "icons/setting.svg",    name: "setting"     }

              ]
        Icon{
            required property var modelData
            required property int index

                anchors.horizontalCenter:parent.horizontalCenter
                source: modelData.icon
                size:leftBar.msize/1.7

                checked: tabcol.currentIndex === index
                onClicked:{
                    console.log(modelData.name," pressed")
                    onClicked: tabcol.currentIndex = index

                }
        }
        }

                    Icon{
                        anchors.horizontalCenter:parent.horizontalCenter

                        source:"icons/down.svg"
                        size:leftBar.msize/2.5
                        mindex:6
                        checked: tabcol.currentIndex === mindex
                        onClicked:{
                            console.log("home pressed")
                            onClicked: tabcol.currentIndex = mindex
                        }


        }
    }

        // Icon{
        //     anchors.horizontalCenter:parent.horizontalCenter

        //     source:"icons/layers.svg"
        //     size:leftBar.msize/1.7
        //     onClicked:{
        //         console.log("layers pressed")
        //     }
        // }
        // Icon{
        //     anchors.horizontalCenter:parent.horizontalCenter

        //     source:"icons/home.svg"
        //     size:leftBar.msize/1.7
        //     onClicked:{
        //         console.log("home pressed")
        //     }
        // }
        // Icon{
        //     anchors.horizontalCenter:parent.horizontalCenter

        //     source:"icons/setting.svg"
        //     size:leftBar.msize/1.7
        //     onClicked:{
        //         console.log("home pressed")
        //     }
        // }
        // Icon{
        //     anchors.horizontalCenter:parent.horizontalCenter

        //     source:"icons/down.svg"
        //     size:leftBar.msize/1.7
        //     onClicked:{
        //         console.log("home pressed")
        //     }
        // }
    }



