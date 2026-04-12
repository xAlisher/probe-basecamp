import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 400
    height: 300
    color: "#1a1a1a"

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 8

        Text {
            text: "probe_ui"
            color: "#ffffff"
            font.pixelSize: 20
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Text {
            text: "scaffold loaded"
            color: "#888888"
            font.pixelSize: 13
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
