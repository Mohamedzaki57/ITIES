import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

pragma ComponentBehavior: Bound
Rectangle{

    id:cenRec
    property int msize: 60
    implicitWidth:msize*14
    implicitHeight:msize*7
    color:"#55808080"
    radius:msize/3
    visible:true
    property bool homepage: false
    property bool electricty: false
    property bool layers: false
    property bool camera: false
    property bool setting:false




    ColumnLayout{

        anchors.fill:parent
        anchors.margins:cenRec.msize/8
        spacing:cenRec.msize/20

        RowLayout {
            id:firstrow
        Layout.fillWidth:true
        Layout.fillHeight:true
        Layout.preferredHeight:2
          spacing:cenRec.msize/7

          RoomsV {
              Layout.fillWidth: true
              Layout.preferredWidth: 3  // same value = equal width
              Layout.fillHeight: true
              radius: cenRec.msize/2

          }

          Roomc{
              Layout.fillWidth: true
              Layout.preferredWidth: 1   // same value = equal width
              Layout.fillHeight: true
              radius: cenRec.msize/2
              bottomSource:"images/sunny.jpeg"
              size:cenRec.msize
              text:"22 ℃"
          }

          // Weather {
          //     id:weath
          //     Layout.fillWidth: true
          //     Layout.preferredWidth: 1     // same value = equal width
          //     Layout.fillHeight: true
          //     tempIcon: "icons/sun.svg"
          //     humidityIcon: "icons/drop.svg"
          //     temperature: 27.4
          //     humidity: 55
          //     textColor:"black"
          //     size:weath.height/3
          // }

          Rectangle {
              Layout.fillWidth: true
              Layout.preferredWidth: 2   // same value = equal width
              Layout.fillHeight: true
              radius: cenRec.msize/1.5
              color: "transparent"
          }

        }
        RowLayout {
            id:secondrow
        Layout.fillWidth:true
        Layout.fillHeight:true
        Layout.preferredHeight:2
          spacing:cenRec.msize/7

          Repeater {
              model: 3
              Rectangle {
                  Layout.fillWidth: true
                  Layout.preferredWidth: 1     // same value = equal width
                  Layout.fillHeight: true
                  radius: cenRec.msize/1.5
                  color: "transparent"//"#ff808080"
              }
          }

        }

    }

/////////////////////////list view
    component RoomsV:ListView{
        id:roomsView
        property real size:40
        property real radius:20

        property real topOpacity: 1.0
        implicitWidth:size*3
        implicitHeight:size*2

        orientation: ListView.Horizontal
        spacing: size / 6
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        footerPositioning:ListView.OverlayFooter
        // snap card by card
        snapMode: ListView.SnapToItem
        highlightRangeMode: ListView.StrictlyEnforceRange

        property int visibleCards: 3
          property real cardWidth: (width - spacing * (visibleCards - 1)) / visibleCards

          model: [
              { photo: "images/living.jpeg",  name: "Living Room" },
              { photo: "images/living2.jpeg", name: "Kitchen" },
              { photo: "images/living.jpeg", name: "Bedroom" },
              { photo: "images/living2.jpeg",    name: "Bathroom" },
              { photo: "images/living.jpeg",  name: "Garden" }
          ]

          delegate: Roomc {
              required property var modelData

              width: roomsView.width
              height: roomsView.height
              radius: roomsView.radius
              bottomSource: modelData.photo
              text: modelData.name
          }
    }

///////////////////////////////room compo
    component Roomc:Rectangle {
        id: card

        property alias bottomSource: bottomImg.source
        property alias topSource: topImg.source
        property real topOpacity: 1.0      // 1 = only top image, 0 = only bottom image
        property real size:40
        property  string text:"loading.."
        implicitWidth:size*3
        implicitHeight:size*2


        radius: cenRec.msize*2
        color: "#ff808080"

        // Both images, clipped to the rounded shape
        Rectangle {
             id: roundMask
             anchors.fill: parent
             radius: card.radius
             color:card.color
             visible: true
             layer.enabled: true
         }
        Item {
            anchors.fill: parent
            layer.enabled: true
            layer.effect: MultiEffect {
                maskEnabled: true
                maskSource: roundMask
            }

            Image {
                id: bottomImg
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop

            }

            Image {
                id: topImg
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
                opacity: card.topOpacity
                Behavior on opacity { NumberAnimation { duration: 250 } }
            }

            Text{
                id:txt
                anchors.bottom:parent.bottom
                anchors.left:parent.left
                anchors.bottomMargin :card.size/4
                anchors.leftMargin:card.size/1.5
               font.pixelSize:card.size/2.3
               font.weight:Font.Bold
               text:card.text
               color:"#262646"

            }
        }

    }



    component Icon:Image {

        property real size: cenRec.msize/2
        width:size
        height:size
        sourceSize.width:size
        sourceSize.height:size
        fillMode:Image.PreserveAspectFit


    }

    ///////////////////////
    component Weather: Rectangle {
        id: weather

        property alias tempIcon: tempImg.source
        property alias humidityIcon: humImg.source
        property real temperature: 0        // °C
        property real humidity: 0           // %
        property real size: 40
        property color textColor: "white"

        implicitWidth: size * 4
        implicitHeight: size * 2
        radius: size / 2
        color: "#66808080"

        RowLayout {
            anchors.fill: parent
            anchors.margins: weather.size / 5
            spacing: weather.size / 6

            // Temperature
            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                Image {
                    id: tempImg
                    Layout.preferredWidth: weather.size
                    Layout.preferredHeight: weather.size
                    Layout.alignment:Qt.AlignTop
                    sourceSize: Qt.size(width, height)
                    fillMode: Image.PreserveAspectFit
                }
                Text {
                    text: Math.round(weather.temperature) + "°C"
                    color: weather.textColor
                    font.pixelSize: weather.size * 0.5
                    font.bold: true
                }
            }

            // Humidity
            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                Image {
                    id: humImg
                    Layout.preferredWidth: weather.size/2
                    Layout.preferredHeight: weather.size/2
                    sourceSize: Qt.size(width, height)
                    fillMode: Image.PreserveAspectFit
                }
                Text {
                    text: Math.round(weather.humidity) + "%"
                    color: weather.textColor
                    font.pixelSize: weather.size * 0.5
                }
            }
        }
    }


    //////////////////////////////////////square compo
    component Square:Rectangle {
        id: root
        property real msize: 80
        property alias icon: img.source
        property alias checked: sw.checked

        implicitWidth: msize * 2.5
        implicitHeight: msize * 1.5
        radius: msize / 6
        color:  "#66808080"

        Image {
            id: img
            anchors { left: parent.left; top: parent.top; margins: root.msize / 6 }
            width: root.msize / 2; height: width
            sourceSize: Qt.size(width, height)
            fillMode: Image.PreserveAspectFit
            opacity: sw.checked ? 1.0 : 0.4          // dim when off
            Behavior on opacity { NumberAnimation { duration: 150 } }
        }

        Switch {
            id: sw
            width:root.msize/2  ; height:width
            anchors { right: parent.right; top: parent.top; margins: root.msize / 12 }
        }
    }


//////////////////////////////slidar compo
    component Slid:Rectangle {
        id: root
        property real msize: 80
        property string title: "Brightness"
        property alias value: slider.value
        property alias from: slider.from
        property alias to: slider.to

        implicitWidth: msize * 2.5
        implicitHeight: msize * 1.5
        radius: msize / 6
        color: "#66808080"

        Text {
            anchors { left: parent.left; top: parent.top; margins: root.msize / 6 }
            text: root.title + ": " + Math.round(slider.value)
            color: "white"
            font.pixelSize: root.msize / 5
        }

        Slider {
            id: slider
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: root.msize / 6 }
            from: 0; to: 100; value: 50
        }
    }
/////////////////////////////////////dial compo
    component Sdial:Rectangle {
        id: root
        property real msize: 80
        property int value: 22
        property int from: 16
        property int to: 30
        property int step: 1
        property string mtext:"temp"

        implicitWidth: msize * 2.5
        implicitHeight: msize * 1.5
        radius: msize / 6
        color: "#66808080"

        RoundButton {
            anchors { left: parent.left; verticalCenter: parent.verticalCenter; leftMargin: root.msize / 6 }
            width: root.msize * 0.6; height: width
            text: "−"

            onClicked: root.value = Math.max(root.from, root.value - root.step)
        }

        Text {
            anchors.top: parent.top

            text:root.mtext
            color:"black"
            font.pixelSize:root.msize/2
            font.weight:Font.DemiBold

        }

        Text {
            anchors.centerIn:parent
            text: root.value
            color: "white"
            font.pixelSize: root.msize / 3
        }

        RoundButton {
            anchors { right: parent.right; verticalCenter: parent.verticalCenter; rightMargin: root.msize / 6 }
            width: root.msize * 0.6; height: width
            text: "+"

            onClicked: root.value = Math.min(root.to, root.value + root.step)
        }
    }
}
