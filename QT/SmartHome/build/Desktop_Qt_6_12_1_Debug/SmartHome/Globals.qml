
pragma Singleton
import QtQuick

QtObject {


    property real scaleFactor : 1


    function dp(value){
        return Math.round(value*scaleFactor)
    }

    // Gold example, replace these six values to change the whole app
    readonly property color background: "#111827"
    readonly property color surface: "#1F2937"
    readonly property color primary: "#3B82F6"
    readonly property color inside :"#876181"
    readonly property color success: "#22C55E"
    readonly property color warning: "#F59E0B"
    readonly property color error: "#EF4444"

    readonly property color textPrimary: "#F8FAFC"
    readonly property color textSecondary: "#94A3B8"
    property real size:192/108
    property real width:(1/size)*1920
    property real height:(1/size)*1920
}
/*
Primary	Main actions and brand identity
Secondary	Supporting actions and elements
Background	Main page background
Surface	Cards, dialogs, panels
Text	Primary and secondary text
Success	Healthy or successful states
Warning	Something needs attention
Error	Critical problems

Fonts
Aa
Inter Modern, highly readable, and excellent for dashboards.

Aa
Roboto  Familiar and practical, especially for Android-like interfaces.

Aa  Manrope A modern geometric style that works well in contemporary dashboards.

For your project, I would use Inter with these approximate sizes:
Element	Desktop size
Main page title	28–32 px
Section title	20–24 px
Card title	16–18 px
Body text	14–16 px
Secondary information	12–14 px
Large measurements	28–36 px
  */