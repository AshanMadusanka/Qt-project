import QtQuick 2.15


Rectangle{
    id:leftSide

    required property Item bottomAnchorTarget
    required property Item rightAnchorTarget

    anchors{
        left:parent.left
        right:leftSide.rightAnchorTarget.left
        top: parent.top
        bottom: leftSide.bottomAnchorTarget.top
    }

    //color: "orange"

    Image {
        id: carRender
        anchors.centerIn: parent
        width: parent.width*0.90
        fillMode: Image.PreserveAspectFit
        source: "qrc:/qt/qml/QtEX1/ui/assets/car1.jpg"
    }


}
