import QtQuick 2.15

Rectangle{
    id:rightSide

    anchors{
        top: parent.top
        right: parent.right
        bottom: bottomBar.top
    }

    width: parent.width * 2/3
    color: "green"
}