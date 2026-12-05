import QtQuick 2.15
import org.kde.plasma.core 2.0 as PlasmaCore

Item {
    id: root
    implicitWidth: 100
    implicitHeight: 40
    property real load: 0.0

    PlasmaCore.DataSource {
        id: sysmon
        engine: "systemmonitor"
        connectedSources: ["cpu"]
        interval: 2000
        onNewData: function(sourceName, data) {
            if (sourceName === "cpu" && data.value !== undefined)
                root.load = Math.min(1, data.value / 100);
        }
    }

    Text {
        anchors.centerIn: parent
        text: "☁ " + Math.round(root.load * 100) + "%"
        color: root.load > 0.8 ? "#9E1B32" : "#D4AF37"
        font.family: "Old Standard TT"
        font.pointSize: 10
    }
}
