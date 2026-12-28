import QtQuick

// Serpantinum's glass effect is left out: active=false makes the view draw solid colours.
Item {
    property bool active: false
    property real radius: 0
    property color tintColor: "transparent"
    property real tintAmount: 0
    property real tintStrength: 0
    property bool forceClear: false
    property real press: 0
    property int shadow: 0
}
