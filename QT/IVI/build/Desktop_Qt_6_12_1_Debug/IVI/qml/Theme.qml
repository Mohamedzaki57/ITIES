pragma Singleton
import QtQuick

QtObject{

    property real scaleFactor:1

    function dp(value){
        return Math.round(value*scaleFactor)
    }

    function icon(name){
        return Qt.resolvedUrl("../icons/"+name+".svg")
    }

    function addimage(name){
        return Qt.resolvedUrl("../images/"+name+".*")
    }

    readonly property real iconSize:dp(50)

    readonly property color background: "#05070D"
    readonly property color bartop: "#0d3b73"
    readonly property color barcen: "#0a1a33"
    readonly property color barbot: "#0a1428"
    readonly property color borders: "#0a1428"
    readonly property color textColor: "#E6EEF8"
    readonly property color offColor: "#5B6BB0"
    readonly property color btnpress_c: "#5B6BB0"
    readonly property color btnnpress_c: "#5B6BB0"
    readonly property color btnzpress_c: "#5B6BB0"
    readonly property color headCard1: "#14243f"
    readonly property color headCard2: "#0B1528"
    readonly property color card: "#24426F"


    readonly property color popupBackground: "#1e293b"
    readonly property color accent:          "#570c4a"
    readonly property color warning:         "orange"
    readonly property color error:           "#b91c1c"

}
