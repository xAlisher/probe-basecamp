import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 480
    height: 640
    color: "#1a1a1a"

    property string apiStatus: "checking…"

    Component.onCompleted: {
        try {
            var result = logos.callModule("package_manager", "getInstalledModules", [])
            if (!result || result === "") {
                root.apiStatus = "not connected"
            } else {
                JSON.parse(result)
                root.apiStatus = "connected"
            }
        } catch (e) {
            root.apiStatus = "not connected"
        }
    }

    // Hidden TextEdit for clipboard export
    TextEdit {
        id: clipboardHelper
        visible: false
    }

    function timestamp() {
        return new Date().toTimeString().slice(0, 8)
    }

    function appendLog(line) {
        logEdit.text += "[" + timestamp() + "] " + line + "\n"
    }

    function callProbe(module, method, args) {
        try {
            var raw = logos.callModule(module, method, args || [])
            if (raw === "") {
                appendLog(module + "." + method + " → (empty response)")
                return
            }
            try {
                var parsed = JSON.parse(raw)
                if (parsed && parsed.error !== undefined) {
                    appendLog(module + "." + method + " → ERROR: " + parsed.error)
                } else {
                    appendLog(module + "." + method + " → " + raw)
                }
            } catch (parseErr) {
                appendLog(module + "." + method + " → " + raw)
            }
        } catch (e) {
            appendLog(module + "." + method + " → ERROR: " + e)
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16
        spacing: 10

        // Header + API status
        RowLayout {
            Layout.fillWidth: true
            Text {
                text: "probe_ui"
                color: "#ffffff"
                font.pixelSize: 18
                font.bold: true
                Layout.fillWidth: true
            }
            Text {
                text: "LogosAPI: " + root.apiStatus
                color: root.apiStatus === "connected" ? "#55cc55" : root.apiStatus === "checking…" ? "#aaaaaa" : "#cc5555"
                font.pixelSize: 12
            }
        }

        // Buttons
        GridLayout {
            columns: 2
            columnSpacing: 8
            rowSpacing: 8
            Layout.fillWidth: true

            Repeater {
                model: [
                    { label: "List installed modules",   module: "package_manager",   method: "getInstalledModules",   args: [] },
                    { label: "List UI plugins",         module: "package_manager",   method: "getInstalledUiPlugins", args: [] },
                    { label: "Probe capability_module", module: "capability_module", method: "getModuleStatus",       args: [] },
                    { label: "Test notes IPC",          module: "notes",             method: "isInitialized",         args: [] },
                    { label: "Probe nonexistent (#7)",  module: "nonexistent_xyzzy", method: "ping",                  args: [] },
                ]
                delegate: Rectangle {
                    Layout.fillWidth: true
                    height: 36
                    color: ma.pressed ? "#3a3a3a" : "#2a2a2a"
                    radius: 4
                    MouseArea {
                        id: ma
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: root.callProbe(modelData.module, modelData.method, modelData.args)
                    }
                    Text {
                        anchors.centerIn: parent
                        text: modelData.label
                        color: modelData.module === "nonexistent_xyzzy" ? "#888800" : "#dddddd"
                        font.pixelSize: 12
                    }
                }
            }
        }

        // Clear + Copy row
        RowLayout {
            spacing: 8
            Layout.fillWidth: true

            Rectangle {
                Layout.fillWidth: true
                height: 32
                color: clearMa.pressed ? "#3a3a3a" : "#2a2a2a"
                radius: 4
                MouseArea {
                    id: clearMa
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: logEdit.text = ""
                }
                Text {
                    anchors.centerIn: parent
                    text: "Clear log"
                    color: "#aaaaaa"
                    font.pixelSize: 12
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 32
                color: copyMa.pressed ? "#3a3a3a" : "#2a2a2a"
                radius: 4
                MouseArea {
                    id: copyMa
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        clipboardHelper.text = logEdit.text
                        clipboardHelper.selectAll()
                        clipboardHelper.copy()
                        appendLog("--- report copied to clipboard ---")
                    }
                }
                Text {
                    anchors.centerIn: parent
                    text: "Copy report"
                    color: "#aaaaaa"
                    font.pixelSize: 12
                }
            }
        }

        // Log pane
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#111111"
            radius: 4

            Flickable {
                id: flickable
                anchors.fill: parent
                anchors.margins: 8
                contentWidth: logEdit.width
                contentHeight: logEdit.height
                clip: true

                TextEdit {
                    id: logEdit
                    width: flickable.width
                    readOnly: true
                    selectByMouse: true
                    wrapMode: TextEdit.Wrap
                    color: "#cccccc"
                    font.pixelSize: 11
                    font.family: "monospace"
                    text: ""

                    onTextChanged: {
                        flickable.contentY = Math.max(0, logEdit.height - flickable.height)
                    }
                }
            }
        }
    }
}
