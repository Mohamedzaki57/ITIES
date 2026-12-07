import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtMultimedia
import QtQuick.Controls

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Ducks Market")

    property bool introfinish: false
    MediaPlayer{
        id : intro
        source:"qrc:/sounds/so1.mp3"


        audioOutput:AudioOutput
        {
                        volume :0.8

                    }
    }
    Rectangle{
        id: introrec
        anchors.fill:parent
        color:"black"
        visible:! window.introfinish
        Image{
            anchors.fill:parent
            source:"qrc:/images/🦆🤳.jpeg"
            fillMode:Image.PreserveAspectCrop

        }
        Timer{
            interval:3000
            repeat:false
            running:true
            onTriggered:{
                intro.stop()
                window.introfinish=true


            }



        }
    }

    Component.onCompleted: {
        intro.play()
    }



    Rectangle {
        id: recmain
        anchors.fill: parent
        color: "#9da8a8"
         visible: window.introfinish

        Image {
            anchors.fill: parent
            source: "qrc:/images/main2.jpeg"
            fillMode: Image.PreserveAspectCrop
        }

        Flickable {
            id: flick

            anchors.fill: parent
            contentWidth: gridmarket1.implicitWidth + 20
            contentHeight: gridmarket1.implicitHeight + 20
            clip: true

            GridLayout {
                id: gridmarket1

                x: 10
                y: 10
                width: flick.width - 20
                height:flick.height -20

                columns: 4
                rows:6
                columnSpacing: 10
                rowSpacing: 10

                Rectangle {
                    id: rec1

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/1.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Text {
                            text: "sasao1"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{
                                    id:rec1by
                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }

                                        onEntered: {
                                            rec1by.color = "#36522f"
                                        }

                                        onExited: {
                                            rec1by.color = "#67a333"
                                        }
                                    }
                        }
                    }
                }


                Rectangle {
                    id: rec2

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/2.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Text {
                            text: "sasao2"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec3

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/3.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao3"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec4

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/4.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao4"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }


                Rectangle {
                    id: rec5

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/5.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao5"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec6

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/6.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao3"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec7

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/7.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao7"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }


                Rectangle {
                    id: rec8

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/8.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao8"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec9

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/9.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao9"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec10

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/10.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao10"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }


                Rectangle {
                    id: rec11

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/11.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao11"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec12

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/12.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao112"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec13

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/13.jpeg"
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }

                        Text {
                            text: "sasao13"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }


                Rectangle {
                    id: rec14

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/2.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Text {
                            text: "sasao14"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec15

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/3.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Text {
                            text: "sasao15"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
                Rectangle {
                    id: rec16

                    Layout.fillWidth: true
                    Layout.preferredHeight: window.height/ 2.5

                    radius: 15
                    color: "#CCB1B5B4"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 5


                        Image {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            source: "qrc:/images/13.jpeg"
                            fillMode: Image.PreserveAspectCrop
                            smooth: true
                        }

                        Text {
                            text: "sasao16"
                            Layout.alignment: Qt.AlignHCenter
                            font.pointSize: 12

                            color: "black"
                        }

                        Rectangle{

                                    Layout.preferredHeight:20
                                    Layout.preferredWidth : 50
                                    Layout.alignment:Qt.AlignHCenter

                                    color:"#67a333"
                                    radius:5
                                    Text {
                                         anchors.centerIn:parent
                                        text: "buy"
                                        Layout.alignment: Qt.AlignHCenter
                                        font.pointSize: 10

                                        color: "white"
                                    }

                                    MouseArea {
                                        anchors.fill: parent

                                        onClicked: {
                                            console.log("Buy button clicked!")
                                        }
                                    }
                        }
                    }
                }
    }

    }
}
}


