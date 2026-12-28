import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

ShellRoot {
    id: shell
    property string startWorkspace: ""

    // close as soon as the focused workspace changes
    Process {
        running: true
        command: ["umbriel", "subscribe", "workspaces"]
        stdout: SplitParser {
            onRead: line => {
                const event = JSON.parse(line);
                const ws = event.data.find(w => w.focused);
                if (!ws) return;
                const key = ws.output + "/" + ws.name;
                if (shell.startWorkspace === "") shell.startWorkspace = key;
                else if (shell.startWorkspace !== key) Qt.quit();
            }
        }
    }

    PanelWindow {
        // covers the whole screen, invisibly, so clicks outside the panel can be caught
        anchors { top: true; bottom: true; left: true; right: true }
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
        WlrLayershell.namespace: "serp-eq"

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.AllButtons
            onClicked: Qt.quit()
        }

        // stops clicks on the panel's empty space reaching the area above
        MouseArea {
            anchors.fill: panel
            acceptedButtons: Qt.AllButtons
        }

        EqPanel {
            id: panel
            anchors.centerIn: parent
            width: implicitWidth
            height: implicitHeight
            focus: true
            Keys.onEscapePressed: Qt.quit()
        }
    }
}
