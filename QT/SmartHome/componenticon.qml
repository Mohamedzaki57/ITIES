// import QtQuick

// component Icon:Item {
//     id: root
//     property alias source: img.source
//     property real size: 40     // icon size
//     property real padding:size*0.3// space between icon and rectangle edge
//     property color color :bg.color
//     signal clicked()

//     implicitWidth: size +2*padding
//     implicitHeight: size +2*padding

//     Rectangle {
//         id: bg
//         anchors.fill: parent
//         radius: root.size
//         color: tap.pressed     ? Qt.rgba(0, 0, 0, 0.25)          // pressed: darker
//              : hover.hovered   ? Qt.rgba(1, 1, 1, 0.10)       // hover: slightly lighter
//              :               "transparent"                   // idle: invisible

//         Behavior on color { ColorAnimation { duration: 120 } }
//     }

//     Image {
//         id: img
//         anchors.centerIn: parent
//         width: root.size
//         height: root.size
//         sourceSize: Qt.size(root.size, root.size)
//         fillMode: Image.PreserveAspectFit
//     }

//     HoverHandler { id: hover; cursorShape: Qt.PointingHandCursor }
//     TapHandler   { id: tap; onTapped: root.clicked() }
// }
