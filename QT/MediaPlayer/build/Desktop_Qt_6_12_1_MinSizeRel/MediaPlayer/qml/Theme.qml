pragma Singleton
import QtQuick 2.15

QtObject {

    property real scaleFactor: 1

    function dp(value){
        return Math.round(value*scaleFactor)
    }

    function icon(name ){
        return Qt.resolvedUrl("../iconsMedia/"+name+".svg")
    }

    readonly property real iconSize:dp(160)
    readonly property real buttonSize:dp(50)
    readonly property real muteIconSize:dp(35)
    //fonts
    readonly property real listFontSize:Math.max(dp(16),12)
    // colours
        readonly property color background:      "#0f172a"
        readonly property color popupBackground: "#1e293b"
        readonly property color textColor:         "white"
        readonly property color accent:          "#570c4a"
        readonly property color warning:         "orange"
        readonly property color error:           "#b91c1c"


}
