import QtQuick
import QtQuick.Controls

import "ui/BottomBar"
import "ui/RightSide"
import "ui/LeftSide"

Window {
    id: root

    required property var systemHandler

    width: 1280
    height: 720
    visible: true
    title: qsTr("Tesla Infotainment")

    BottomBar{
       id: bottomBar
    }


    RightSide{
        id: rightSide
        bottomAnchorTarget: bottomBar
        systemHandler: root.systemHandler
    }

    LeftSide{
        id: leftSide
        bottomAnchorTarget: bottomBar
        rightAnchorTarget: rightSide
    }
}
