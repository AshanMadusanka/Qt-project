import QtQuick 2.15

Rectangle{
    id : bottomBar
    anchors{
        left: parent.left
        right: parent.right
        bottom: parent.bottom
    }

    color: "black"
    height: parent.height/12

    Image {
        id: carIcon
        anchors{
            left: bottomBar.left
            leftMargin: 20
            verticalCenter:parent.verticalCenter

        }

        height: parent.height * 0.85
        fillMode: Image.PreserveAspectFit

        source: "qrc:/qt/qml/QtEX1/ui/assets/car_50px.png"
    }

}