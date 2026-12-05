import QtQuick 2.15

Item {
    id: root
    implicitWidth: 180
    implicitHeight: 40

    Text {
        anchors.centerIn: parent
        text: "☦ Синодик: /var/log/synodik"
        color: "#D4AF37"
        font.family: "Old Standard TT"
        font.pointSize: 9
    }
    // Полные записи подаёт scripts/system/synodik.sh; виджет — врата к книге.
}
