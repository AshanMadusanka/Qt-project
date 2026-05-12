import QtQuick 2.15


Rectangle{
    id:leftSide

    anchors{
        left:parent.left
        right:rightSide.left
        top: parent.top
        bottom: bottomBar.top
    }

    // color: "white"

    Image {
        id: carRender
        anchors.centerIn: parent
        width: parent.width*0.80
        fillMode: Image.PreserveAspectFit
        source: "qrc:/qt/qml/QtEX1/ui/assets/car1.jpg"
    }


}
