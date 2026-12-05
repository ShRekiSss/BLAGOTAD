import QtQuick 2.15
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root
    implicitWidth: 200
    implicitHeight: 48

    property var memory: ({
        "12-05": "Преподобного Саввы Освященного",
        "01-07": "Святителя Иоанна Крестителя",
        "12-25": "Рождество Христово"
    })

    property string today: {
        const d = new Date();
        const key = ("0" + (d.getMonth() + 1)).slice(-2) + "-" + ("0" + d.getDate()).slice(-2);
        return memory[key] || "День памяти святого";
    }

    Text {
        anchors.centerIn: parent
        text: new Date().toLocaleDateString(Qt.locale(), "dd MMMM") + " — " + root.today
        color: "#F6D888"
        font.family: "Old Standard TT"
        font.pointSize: 10
        elide: Text.ElideRight
        width: root.width - 8
        horizontalAlignment: Text.AlignHCenter
    }
}
