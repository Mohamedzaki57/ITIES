import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
pragma ComponentBehavior: Bound
Rectangle {

    id:home
    width:Theme.dp(1600)
    height:Theme.dp(900)
    color:Theme.background

    //App
    property bool playing: true
    property var eqLevels:[2,3,4,5,3,2,5,4,2,3,2,1]
    property real temperature:22
    property bool hvac_mode_auto:true
    property int currentTab:0
    function notify(message){
        console.log("[IVI]"+message)
    }

    Timer{
        interval:200
        repeat:true
        running:home.playing
        onTriggered:{
            home.eqLevels=home.eqLevels.map(()=>1+(Math.floor(Math.random()*5)))

                }
    }

    component Icon:Image{
        property real size:Theme.dp(28)
        width:size
        height:size
        sourceSize.height:size
        sourceSize.width:size
        fillMode:Image.PreserveAspectFit
    }

    component CircleButton:Rectangle{
        id:circle_btn
        property url iconSrc
        property string label
        property real iconSize:32
        property bool highlighted:false
        signal clicked()
        implicitWidth:Theme.dp(75)
        implicitHeight:Theme.dp(75)
        radius:Theme.dp(width/2)
        color:circle_btn_tap.pressed ?"#1E3A66":highlighted?"#16305A":"#111F38"
        border.color:highlighted?"#3E74C4":"#2A4A7A"
        border.width:2
        Icon{
            anchors.centerIn:parent
            source:circle_btn.iconSrc
            size:circle_btn.iconSize
            visible:true
        }
        Text{
            anchors.centerIn:parent
            visible:circle_btn.label!==""
            text:circle_btn.label
            color:Theme.textColor
            font.pixelSize:Theme.dp(20)
            font.weight:Font.DemiBold

        }
        scale:circle_btn_tap.pressed?0.95:1.0

        TapHandler{
            id:circle_btn_tap
            gesturePolicy:TapHandler.ReleaseWithinBounds
            onTapped:circle_btn.clicked()
        }
    }

    ///Card with header
    component Card:Rectangle{
        id:card
        property string title
        property url iconSrc

        signal headerClicked()
        radius:Theme.dp(20)
        border.color:"#24426f"
        border.width:2
        gradient:Gradient{
            GradientStop{
                position:0.0
                color:"#14243f"
            }
            GradientStop{
                position:1.0
                color:"#0b1528"
            }
        }

        //header
        Item{
            id:header
            anchors{
                left:parent.left
                right:parent.right
                top:parent.top
            }
            height:Theme.dp(85)

            Rectangle{
                anchors.fill:parent
                anchors.margins:2
                radius:card.radius
                color:"#ffffff"
                opacity:headerTap.pressed?0.06:0.0

            }
            TapHandler{
                id:headerTap
                gesturePolicy:TapHandler.ReleaseWithinBounds
                onTapped:card.headerClicked()
            }

            Row{
                anchors.left:parent.left
                anchors.leftMargin:Theme.dp(30)
                anchors.verticalCenter:parent.verticalCenter
                spacing:Theme.dp(20)

                Icon{
                    anchors.verticalCenter:parent.verticalCenter
                    source:card.iconSrc
                    size:Theme.dp(46)
                }

                Text{
                    anchors.verticalCenter:parent.verticalCenter
                    text:card.title
                    color:"#E6EEF8"
                    font.pixelSize:40
                }
            }
            Icon{
                anchors.right:parent.right
                anchors.rightMargin:Theme.dp(20)
                anchors.verticalCenter:parent.verticalCenter
                size:Theme.dp(40)
                source:"../icons/right.svg"

            }
            Rectangle{
                anchors.bottom:parent.bottom
                width:parent.width
                height:2
                color:"#24426F"
            }
        }

        Item{
            id:body
            anchors{
                left:parent.left
                right:parent.right
                top:header.bottom
                bottom:parent.bottom
            }
        }
    }

    //howeScreen
    ColumnLayout{
        anchors.fill:parent
        anchors.margins:Theme.dp(15)
        spacing:Theme.dp(20)

        //1.Topstatusbar
        TopStatucbar{
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.dp(80)
            onItemClicked:(message)=>home.notify(message)
        }
        //2.maincards
        RowLayout{
            Layout.fillWidth:true
            Layout.fillHeight:true
            spacing:Theme.dp(20)

            //2.1
            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:7
                title:"Map"
                iconSrc:"../icons/location.svg"
                onHeaderClicked:home.notify("Map Card Opened")
                Item{
                    id:mapArea
                    anchors.fill:parent
                    anchors.margins:2
                    TapHandler{
                        gesturePolicy:TapHandler.ReleaseWithinBounds
                        onTapped:home.notify("Map Tapped")

                    }
                    Image{
                        id:mapImage
                        source:"../images/Mountain View Wallpaper, Living Room Interior Wallpaper, Cozy Home.jpeg"
                        anchors.fill:parent
                        fillMode:Image.PreserveAspectFit
                        visible:false
                    }
                    Item{
                        id:mapMask
                        anchors.fill:parent
                        visible:false
                        layer.enabled:true
                        Rectangle{
                            y:-20
                            width:parent.width
                            height:parent.height+20
                            radius:Theme.dp(20)
                        }
                    }
                    MultiEffect{

                        anchors.fill:parent
                        source:mapImage
                        maskEnabled:true
                        maskSource:mapMask
                        maskThresholdMin:0.5
                        maskSpreadAtMin:1.0
                    }
                }

                Column{
                    anchors.left:parent.left
                    anchors.leftMargin:Theme.dp(25)
                    anchors.bottom:parent.bottom
                    anchors.bottomMargin:Theme.dp(25)
                    spacing:Theme.dp(13)

                    CircleButton{
                        label:"3D"
                        onClicked:home.notify("Map: 3D View")

                    }
                    CircleButton{
                        iconSrc:"../icons/add.svg"
                        onClicked:home.notify("Map: Zoom in")

                    }
                    CircleButton{
                        iconSrc:"../icons/remove.svg"
                        onClicked:home.notify("Map: Zoom out")

                    }


                }
            }

            //2.2
            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:6
                title:"Radio"
                iconSrc:"../icons/antella.svg"
                onHeaderClicked:home.notify("Radio Card Opened")

                ColumnLayout{
                    anchors.fill:parent
                    anchors.margins:Theme.dp(25)
                    spacing:0

                    Row{
                        Layout.alignment:Qt.AlignHCenter
                        spacing:Theme.dp(15)
                        TapHandler{
                            gesturePolicy: TapHandler.ReleaseWithinBounds
                            onTapped:home.notify("Station is tapped")

                        }
                        Text{
                            id:freq
                            text:qsTr("95.4")
                            color:Theme.textColor
                            font.pixelSize:Theme.dp(100)
                            font.weight:Font.Bold

                        }
                        Text{
                            anchors.baseline:freq.baseline
                            text:qsTr("FM")
                            color:Theme.textColor
                            font.pixelSize:Theme.dp(45)
                            font.weight:Font.DemiBold
                        }

                    }

                    Text{
                        Layout.alignment:Qt.AlignHCenter
                        text:"Radio Station"
                        color:Theme.textColor
                        font.pixelSize:Theme.dp(32)
                    }

                    //Audio Equalizer
                    Row{
                        Layout.alignment:Qt.AlignHCenter
                        Layout.preferredHeight:Theme.dp(5*16)
                        spacing:Theme.dp(5)
                        Repeater{
                            model:home.eqLevels.length
                            delegate:Column{
                                id:eqColumn
                                required property int index
                                anchors.bottom: parent.bottom
                                spacing:Theme.dp(5)
                                Repeater{

                                    model:home.eqLevels[eqColumn.index]
                                    delegate:Rectangle{
                                        required property int index
                                        width:Theme.dp(22)
                                        height:Theme.dp(12)
                                        radius:Theme.dp(2)
                                        color: index===0?"#6EC1FF":"#1E88E5"
                                    }


                                }


                            }

                        }
                    }
                        Row{
                            Layout.alignment:Qt.AlignHCenter
                            spacing:Theme.dp(35)
                            CircleButton{
                                anchors.verticalCenter:parent.verticalCenter
                                iconSrc:"../icons/previus.svg"
                                iconSize:Theme.dp(40)
                                onClicked:home.notify("Radio: prev")
                            }

                            CircleButton{
                                width:Theme.dp(100)
                                height:Theme.dp(100)
                                iconSize:Theme.dp(80)
                                iconSrc:home.playing ? "../icons/stop.svg":"../icons/resume.svg"
                                onClicked:{
                                    home.playing=!home.playing
                                    home.notify(home.playing ? "Radio: Play":"Radio: Pause")
                                }
                            }
                            CircleButton{
                                anchors.verticalCenter:parent.verticalCenter
                                iconSrc:"../icons/next.svg"
                                iconSize:Theme.dp(40)
                                onClicked:home.notify("Radio: next")
                            }
                        }

                }
            }
            //2.3

            Card{
                Layout.fillWidth:true
                Layout.fillHeight:true
                Layout.preferredWidth:1
                Layout.horizontalStretchFactor:6
                title:"HVAC"
                iconSrc:"../icons/snow.svg"
                onHeaderClicked:home.notify("HVAC Card Opened")

                Image{
                    anchors.left:parent.left
                    anchors.leftMargin:Theme.dp(20)
                    anchors.top:parent.top
                    anchors.topMargin:Theme.dp(40)
                    width:parent.width*0.5
                    height:width*0.5
                    source:"../images/Mountain View Wallpaper, Living Room Interior Wallpaper, Cozy Home.jpeg"
                    fillMode:Image.PreserveAspectFit
                    opacity:airTap.pressed?0.6:1.0
                    TapHandler{
                        id:airTap
                        gesturePolicy:TapHandler.ReleaseWithinBounds
                        onTapped:home.notify("HVAC:Air_Flow direction")

                    }
                }
            //======= seat ========
                Image{
                    anchors.right:parent.right
                    anchors.rightMargin:Theme.dp(15)
                    anchors.top:parent.top
                    anchors.topMargin:Theme.dp(15)
                    width:Theme.dp(220)
                    height:width
                    source:"../images/Mountain View Wallpaper, Living Room Interior Wallpaper, Cozy Home.jpeg"
                    fillMode:Image.PreserveAspectFit
                    opacity:seatTap.pressed?0.6 : 1.0
                    TapHandler{
                        id:seatTap
                        gesturePolicy:TapHandler.ReleaseWithinBounds
                        onTapped:home.notify("HVAC : Seat Setting")
                    }
                }

                //====== Temperature ========
                ColumnLayout{
                    anchors.left:parent.left
                    anchors.right:parent.right
                    anchors.bottom:parent.bottom
                    anchors.margins:Theme.dp(25)
                    spacing:Theme.dp(17)

                    Row{
                        spacing:8
                        Text{
                            id:tempText
                            text:home.temperature%1===0 ? home.temperature:home.temperature.toString
                            color:Theme.textColor
                            font.pixelSize:Theme.dp(80)
                            font.weight:Font.DemiBold
                        }

                        Text{
                            anchors.baseline:tempText.baseline
                            text:qsTr("℃")
                            color:Theme.textColor
                            font.pixelSize:Theme.dp(40)



                        }
                    }
                    Rectangle{
                        Layout.fillWidth:true
                        Layout.preferredHeight:Theme.dp(2)
                        color:Theme.card

                    }
                    RowLayout{
                        Layout.fillWidth:true
                        CircleButton{
                            iconSrc:Theme.icon("remove")
                            iconSize:Theme.dp(35)
                            onClicked:{
                                home.temperature=Math.max(16,home.temperature-1)
                                home.notify("Temperature"+home.temperature+"℃")
                            }
                        }
                        Text{
                            Layout.fillWidth:true
                            horizontalAlignment:Text.AlignHCenter
                            text:home.hvac_mode_auto?"Auto":"Manual"
                            color:Theme.textColor
                            font.pixelSize:Theme.dp(35)
                            opacity:autoTap.pressed?0.5:1.0
                            TapHandler{
                                id:autoTap
                                gesturePolicy:TapHandler.ReleaseWithinBounds
                                onTapped:{
                                    home.notify("HVAC:Auto Mode")
                                    home.hvac_mode_auto=!(home.hvac_mode_auto)
                                }
                            }
                        }
                        CircleButton{
                            iconSrc:Theme.icon("add")
                            iconSize:Theme.dp(35)
                            onClicked:{
                                home.temperature=Math.min(30,home.temperature+1)
                                home.notify("Temperature"+home.temperature+"℃")

                            }
                        }
                    }
                }
            }
        }

        Rectangle{
            Layout.fillWidth:true
            Layout.preferredHeight:Theme.dp(120)
            radius:Theme.dp(30)
            color:Theme.headCard2
            border.width:Theme.dp(2)
            border.color:Theme.card
            RowLayout{
                anchors.fill:parent
                anchors.margins:Theme.dp(5)
                spacing:0
                Repeater{
                    model:[
                    {label:"Home",icon:"../icons/setting.svg"},
                        {label:"Navigation",icon:"../icons/setting.svg"},
                        {label:"Media",icon:"../icons/setting.svg"},
                        {label:"Phone",icon:"../icons/setting.svg"},
                        {label:"settings",icon:"../icons/setting.svg"}
                    ]

                    delegate:Item{
                        id:tab
                        required property var modelData
                        required property int index
                        readonly property bool selected:home.currentTab===index
                        Layout.fillWidth:true
                        Layout.fillHeight:true
                        Rectangle{
                            anchors.fill:parent
                            radius:Theme.dp(24)
                            visible:tab.selected
                            border.color:Theme.borders
                            border.width:Theme.dp(2)
                            gradient:Gradient{
                                GradientStop{position:0.0; color:"#1F6fE0"}
                                GradientStop{position:1.0; color:"#0D3A8C"}


                            }
                        }
                        Column{
                            anchors.centerIn:parent
                            spacing:Theme.dp(5)
                            Icon{
                                anchors.horizontalCenter:parent.horizontalCenter
                                size:Theme.dp(50)
                                source:tab.modelData.icon

                            }
                            Text{
                                anchors.horizontalCenter:parent.horizontalCenter
                                text:tab.modelData.label
                                color:Theme.textColor
                                font.pixelSize:Theme.dp(25)
                            }
                        }
                        Rectangle{
                            anchors.right:parent.right
                            anchors.verticalCenter:parent.verticalCenter
                            width:Theme.dp(1)
                            height:parent.height*0.5
                            color:Theme.textColor
                            visible:tab.index<4 && !tab.selected
                        }

                        TapHandler{
                            gesturePolicy:TapHandler.ReleaseWithinBounds
                            onTapped:{
                                home.currentTab=tab.index
                                home.notify(tab.modelData.label+"tab selected")
                            }

                        }
                    }


                }
            }
        }
    }
}
