import QtQuick 2.15
import QtMultimedia 5.15

Item {
    id: root
    implicitWidth: 80
    implicitHeight: 40

    SoundEffect {
        id: bellSound
        source: "/usr/share/sounds/svyatos/campan-notification.wav"
    }
    Text {
        anchors.centerIn: parent
        text: "☦ Кампан"
        color: "#D4AF37"
        font.family: "Old Standard TT"
        font.pointSize: 10
    }
    MouseArea {
        anchors.fill: parent
        onClicked: root.bellSound.play()
    }
}
