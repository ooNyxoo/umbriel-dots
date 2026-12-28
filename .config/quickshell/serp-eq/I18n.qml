pragma Singleton
import QtQuick
import Quickshell

Singleton {
    readonly property bool rtl: false
    function t(key, fallback) {
        if (fallback !== undefined) return fallback;
        var last = key.split(".").pop();
        return last.charAt(0).toUpperCase() + last.slice(1);
    }
}
