pragma Singleton
import QtQuick
import Quickshell

Singleton {
    readonly property string runDir: (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/serp-eq-ui"
    readonly property string stateDir: (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/serp-eq"
    readonly property string script: Quickshell.shellDir + "/equalizer.sh"
}
