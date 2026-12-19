import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

pragma ComponentBehavior: Bound
Rectangle{

    id:cenRec
    property int msize: 60
    implicitWidth:msize*14
    implicitHeight:msize*6.8
    color:"#55808080"
    radius:msize/3
    visible:true
    property bool homepage: false
    property bool electricty: false
    property bool layers: false
    property bool camera: false
    property bool setting:false
    property int curRoom: 0
       signal roomSelected(int index)

       // the tab bar changed curRoom, so scroll to that room
       onCurRoomChanged: if (curRoom !== roomsViews.page) roomsViews.goTo(curRoom)


    ColumnLayout{

        anchors.fill:parent
        anchors.margins:cenRec.msize/14
        spacing:cenRec.msize/20

        RowLayout {
            id:firstrow
        Layout.fillWidth:true
        Layout.fillHeight:true
        Layout.preferredHeight:2
          spacing:cenRec.msize/7

          RoomsV {
              id:roomsViews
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


          Rectangle {
              Layout.fillWidth: true
              Layout.preferredWidth: 2   // same value = equal width
              Layout.fillHeight: true
              radius: cenRec.msize/1.5
              color: "transparent"
              Musicplayer{
                  width:parent.width

              }
          }

        }
        RowLayout {
            id:secondrow
        Layout.fillWidth:true
        Layout.fillHeight:true
        Layout.preferredHeight:2
          spacing:cenRec.msize/7

            LightPanel {

                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth: 1

            }
          Repeater {
              model: 2
              Rectangle {
                  Layout.fillWidth: true
                  Layout.preferredWidth: 1     // same value = equal width
                  Layout.fillHeight: true
                  radius: cenRec.msize/1.5
                  color:"transparent"//"#ff808080"
              }
          }

        }

    }

//////////////////////////music player//////////////////
    component Musicplayer:Rectangle{
      id:music
      property real volume:40
      property real timepos:2
      property bool pause:true
      property int brightness: 50          // keeps the int value

      MySlider {
          from: 0
          to: 100
          value: parent.brightness                       // property -> slider
          onMoved: parent.brightness = Math.round(value) // slider -> property
      }

      Text { text: "Brightness: " + parent.brightness }


    }
    /////////////////////////////////////


    component LightPanel:Rectangle {
        id: panel

        property real size:300
        implicitWidth: size
        implicitHeight:size
        radius: 20
        color: "#33000000"

        ListModel {
            id: lightsModel
            ListElement { name: "Ceiling";    on: true;  level: 80 }
            ListElement { name: "Desk Lamp";  on: false; level: 50 }
            ListElement { name: "Wall Light"; on: true;  level: 30 }
            ListElement { name: "LED Strip";  on: false; level: 100 }
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: panel.width/20
            spacing:panel.width/25

            Text {
                text: "Lighting"
                color: "white"
                font.pixelSize: panel.width/12
                font.weight: Font.Bold
            }

            GridLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                columns: 2
                rowSpacing: panel.width/24
                columnSpacing:panel.width/24

                Repeater {
                    model: lightsModel

                    LightModule {
                        required property int index
                        required property string name
                        required property bool on
                        required property int level

                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        Layout.preferredWidth: 1
                        Layout.preferredHeight: 1

                        lightOn: on
                        onToggled: (v) => lightsModel.setProperty(index, "on", v)
                        onLevelMoved: (v) => lightsModel.setProperty(index, "level", v)
                    }
                }
            }
        }
    }
    /////////////////////////////////

    component LightModule:Rectangle {
        id: module

        property string name: "Light"
        property bool lightOn: false
        property int level: 50
        property color accent: "#E8C98A"

        signal toggled(bool on)
        signal levelMoved(int level)

        radius: 16
        color: "#22FFFFFF"
        border.width: 1
        border.color: lightOn ? module.accent : "#33FFFFFF"
        Behavior on border.color { ColorAnimation { duration: 150 } }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: parent.width/12
            spacing: parent.width/12

            // Name + switch
            RowLayout {
                Layout.fillWidth: true

                Text {
                    Layout.fillWidth: true
                    text: module.name
                    color: "white"
                    font.pixelSize: parent.width/12
                    font.weight: Font.DemiBold
                    elide: Text.ElideRight
                }

                Switch {
                    id: sw
                    checked: module.lightOn
                    onToggled: module.toggled(checked)

                    indicator: Rectangle {
                        implicitWidth: module.width/4
                        implicitHeight: module.width/6
                        radius: height / 2
                        x: sw.leftPadding
                        y: parent.height / 2 - height / 2
                        color: sw.checked ? module.accent : "#55FFFFFF"
                        Behavior on color { ColorAnimation { duration: 150 } }

                        Rectangle {
                            anchors.verticalCenter:parent.verticalCenter
                            width: parent.width*0.4; height: parent.height* 0.65; radius: parent.height* 0.65
                            y: 3
                            x: sw.checked ? parent.width - width - 3 : 3
                            color: "white"
                            Behavior on x { NumberAnimation { duration: 150 } }
                        }
                    }
                }
            }

            // Slider + value
            RowLayout {
                implicitWidth:module.width/2
                spacing: 10

                MySlider {
                    Layout.fillWidth: true
                    enabled: module.lightOn
                    opacity: module.lightOn ? 1.0 : 0.4
                    fillColor: module.accent
                    from: 0
                    to: 100
                    value: module.level
                    onMoved: module.levelMoved(Math.round(value))
                }

                Text {
                    Layout.preferredWidth: module.width/2
                    horizontalAlignment: Text.AlignTop
                    text: module.level + "%"
                    color: "white"
                    font.pixelSize: 14
                }
            }
        }
    }
//////////////////////////////slidar///////////
      component MySlider:Slider {
          id: control

          // things you can change from outside
          property color trackColor: "#44FFFFFF"      // empty part
          property color fillColor: "#684a80"         // filled part
          property color handleColor: "#14091c"
          property color handleBorder: "#492961"
          property real trackHeight: 8
          property real handleSize: 26
          property real size:300
          implicitWidth: size
          implicitHeight: size/15

          from: 0
          to: 100
          stepSize: 1          // whole numbers only
          snapMode: Slider.SnapAlways

          background: Rectangle {
              x: control.leftPadding
              y: control.topPadding + control.availableHeight / 2 - height / 2
              width: control.availableWidth
              height: control.trackHeight
              radius: height / 2
              color: control.trackColor

              // filled part
              Rectangle {
                  width: control.visualPosition * parent.width
                  height: parent.height
                  radius: parent.radius
                  color: control.fillColor
              }
          }

          handle: Rectangle {
              x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
              y: control.topPadding + control.availableHeight / 2 - height / 2
              width: control.handleSize
              height: control.handleSize
              radius: width / 2
              color: control.handleColor
              border.width: control.pressed ? 3 : 2
              border.color: control.handleBorder
              scale: control.pressed ? 1.15 : 1.0
              Behavior on scale { NumberAnimation { duration: 100 } }
          }
      }
/////////////////////////list view/////////////////////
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
         property real step: roomsView.width
        // number of dots = number of positions you can scroll to
            property int pages: Math.max(1, count )
            // follows the swipe live
            property int page: Math.max(0, Math.min(pages - 1,
                               Math.round((contentX - originX) / step)))
        onMovementEnded: if (page !== cenrec.curRoom) cenrec.roomSelected(page)

            function goTo(i) {
                slide.to = originX + i * step
                slide.restart()
            }

            NumberAnimation {
                id: slide
                target: roomsView
                property: "contentX"
                duration: 300
                easing.type: Easing.OutCubic
            }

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
          // Dots
           PageIndicator {
               anchors.bottom:parent.bottom
               anchors.horizontalCenter:parent.horizontalCenter
               // anchors.bottomMargin:roomsView.size/20
               count: roomsView.pages
               currentIndex: roomsView.page
               interactive: true                       // tap a dot to jump to it
               onCurrentIndexChanged: if (currentIndex !== roomsView.page)
                                          roomsView.goTo(currentIndex)

               delegate: Rectangle {
                   required property int index
                   implicitWidth: index === roomsView.page ? 18 : 8
                   implicitHeight: 8
                   radius: 4
                   color: index === roomsView.page ? "#E8C98A" : "#66FFFFFF"
                   Behavior on implicitWidth { NumberAnimation { duration: 150 } }
                   Behavior on color { ColorAnimation { duration: 150 } }
                   TapHandler { onTapped: cenrec.roomSelected(index) }

               }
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
