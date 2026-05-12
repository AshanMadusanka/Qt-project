import QtQuick
import QtQuick.Controls

import "ui/BottomBar"
import "ui/RightSide"
import "ui/LeftSide"

Window {
    width: 1280
    height: 720
    visible: true
    title: qsTr("Tesla Infotainment")

    BottomBar{
       id: bottomBar
    }


    RightSide{
        id: rightSide

    }

    LeftSide{
        id: leftSide

        color: "orange"
    }
}
