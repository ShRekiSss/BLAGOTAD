import QtQuick 2.15

Item {
    id: root
    implicitWidth: 110
    implicitHeight: 40
    property bool burning: true

    Row {
        anchors.centerIn: parent
        spacing: 6
        Rectangle {
            width: 12; height: 18; radius: 6
            color: root.burning ? "#E8C15A" : "#6B1F1F"
            border.color: "#F6D888"; border.width: 1
        }
        Text {
            text: root.burning ? "Лампада горит" : "Лампада погасла"
            color: root.burning ? "#F6D888" : "#C06060"
            font.family: "Old Standard TT"; font.pointSize: 9
            anchors.verticalCenter: parent.verticalCenter
        }
    }
    MouseArea {
        anchors.fill: parent
        onClicked: root.burning = !root.burning
    }
}
