import QtQuick

import QtQuick.Controls.Material
import QtQuick.Controls

ApplicationWindow {
    id: window
    property int scope:500
    width: 1.78*scope
    height: scope
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("smart home ")


    Image {
        anchors.fill: parent
        source: "images/home 2.jpeg"
        fillMode: Image.PreserveAspectCrop
    }

    SmartMain{
        anchors.centerIn:parent
        gap:window.height
    }




}

/*
  color:#99808080
  2:#66808080
   : hover.hovered     ? Qt.rgba(1, 1, 1, 0.10)
   color: tap.pressed       ? Qt.rgba(0, 0, 0, 0.25)
  */
//     Rectangle {
//         id: theHome
//         anchors.fill: parent
//         color: "#9da8a8"
//         // visible: window.

//         Image {
//             anchors.fill: parent
//             source: "qrc:/images/myhome.jpeg"
//             fillMode: Image.PreserveAspectCrop
//         }

//         Rectangle {
//             id: mainRec

//             x: window.width / 8
//             y: window.height / 7

//             width: window.width - ((window.width / 8) * 2)
//             height: window.height - ((window.height / 7) * 2)
//             anchors.centerIn: Qt.AlignCenter
//             color: "#99808080"
//             radius: 50
//             RowLayout {
//                 id: mainRow
//                 anchors.fill: parent
//                 spacing: 5

//                 Rectangle {
//                     id: rightRec
//                     Layout.margins: 10
//                     Layout.alignment: Qt.AlignVCenter
//                     Layout.preferredHeight: parent.height - 100
//                     Layout.preferredWidth: parent.width / 20
//                     color: "#99808080"
//                     radius: 100

//                     ColumnLayout{
//                         id: controlscol
//                         anchors.fill: parent
//                         anchors.margins:5
//                         spacing:10
//                         visible: true

//                         Image {
//                             id: settingsIcon

//                             source: "qrc:/images/homeicon.png"


//                             Layout.alignment: Qt.AlignHCenter
//                             Layout.preferredWidth: 35
//                             Layout.preferredHeight: 35
//                             opacity: mouseArea.containsMouse ? 0.6 : 1.0

//                             MouseArea {
//                                 id: mouseArea
//                                 anchors.fill: parent
//                                 hoverEnabled: true

//                                 onClicked: {
//                                     console.log("Settings clicked")
//                                 }
//                             }
//                         }
//                     }
//                 }

//                 ColumnLayout {
//                     id: secCenCol
//                     spacing: 10
//                     Layout.margins: 10
//                     Layout.fillWidth: true
//                     Layout.fillHeight: true

//                     Rectangle {
//                         id: topRec
//                         Layout.fillWidth: true
//                         Layout.preferredHeight: parent.height / 8
//                         Layout.alignment: Qt.AlignVCenter
//                         color: "#99808080"
//                         radius: 70
//                         Layout.margins: 5

//                         RowLayout {}
//                     }

//                     Rectangle {
//                         id: cenRec
//                         Layout.fillWidth: true
//                         Layout.fillHeight: true
//                         color: "#66808080"
//                         radius: 30
//                         Layout.margins: 10

//                         GridLayout {
//                             anchors.fill: cenRec
//                             anchors.centerIn: cenRec
//                             anchors.margins: 20

//                             columns: 4
//                             rowSpacing: 10
//                             columnSpacing: 10
//                             Rectangle {
//                                 id: fircenRec
//                                 Layout.alignment: Qt.AlignTop

//                                 Layout.preferredWidth: cenRec.width - 50
//                                 Layout.preferredHeight: cenRec.height / 3
//                                 color: "#66808080"
//                                 radius: 30

//                                 RowLayout {
//                                     id: firRowmed
//                                     spacing: 10
//                                     anchors.margins: 10
//                                     anchors.fill: parent

//                                     Rectangle {
//                                         id: firRowRec
//                                         Layout.fillHeight: true
//                                         Layout.fillWidth: true
//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: secRowRec
//                                         Layout.fillHeight: true
//                                         Layout.preferredWidth: parent.width / 3
//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: thrdRowRec
//                                         Layout.fillHeight: true
//                                         Layout.fillWidth: true
//                                         color: "white"
//                                         radius: 30
//                                     }
//                                 }
//                             }

//                             Rectangle {
//                                 id: seccenRec

//                                 Layout.fillHeight: true
//                                 Layout.fillWidth: true
//                                 color: "#FF808080"
//                                 radius: 30

//                                 GridLayout {
//                                     id: grdcen
//                                   anchors.fill:parent
//                                   anchors.centerIn:parent

//                                     columns: 4
//                                     rowSpacing: 10
//                                     columnSpacing: 10
//                                     Rectangle {
//                                         id: firGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4

//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: secGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4

//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: thrdGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4
//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: frthGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4
//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: fifthGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4

//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                     Rectangle {
//                                         id: sxthGrdRec
//                                         Layout.preferredHeight: parent.height / 4
//                                         Layout.preferredWidth: parent.width / 4

//                                         color: "#99808080"
//                                         radius: 30
//                                     }
//                                 }
//                             }
//                         }
//                     }
//                     Rectangle {
//                         id: bottomRec
//                         Layout.preferredWidth: parent.width - (parent.width / 4)
//                         Layout.preferredHeight: parent.height / 12
//                         Layout.alignment: Qt.AlignHCenter
//                         color: "#99808080"
//                         radius: 100
//                         Layout.margins: 10
//                         RowLayout {}
//                     }
//                 }
//             }
//         }
//     }
// }
