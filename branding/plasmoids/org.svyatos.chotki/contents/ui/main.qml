import QtQuick 2.15

Item {
    id: root
    implicitWidth: 96
    implicitHeight: 40
    property int beads: 0

    Text {
        anchors.centerIn: parent
        text: "☩ " + root.beads
        color: "#F6D888"
        font.family: "Old Standard TT"
        font.pointSize: 12
    }
    MouseArea {
        anchors.fill: parent
        onClicked: root.beads++
    }
}
