
pragma Singleton
import QtQuick

QtObject {
    // Gold example, replace these six values to change the whole app
    readonly property color glassTop:    "#B3F3D9A4"
    readonly property color glassMid:    "#99C9A05A"
    readonly property color glassBottom: "#99876A2E"
    readonly property color hoverColor:  "#24FFF3D6"
    readonly property color pressColor:  "#4D5A4416"
    readonly property color fieldTop:    "#80F3D9A4"
    property real size:192/108
    property real width:(1/size)*1920
    property real height:(1/size)*1920
}