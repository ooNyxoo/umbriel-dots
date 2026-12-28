import QtQuick

Rectangle {
    id: pill
    property string label: ""
    property bool on: false
    signal clicked()
    implicitHeight: 28
    implicitWidth: 80
    radius: ThemeBackend.borderRadius
    color: on ? ThemeBackend.mauve : (area.containsMouse ? ThemeBackend.surface1 : ThemeBackend.surface0)
    scale: area.pressed ? 0.95 : 1.0
    Behavior on color { ColorAnimation { duration: 150 } }
    Behavior on scale { NumberAnimation { duration: 100 } }
    Text {
        anchors.centerIn: parent
        text: pill.label
        color: pill.on ? ThemeBackend.base : ThemeBackend.text
        font.family: ThemeBackend.fontFamily
        font.pixelSize: 12
        font.bold: true
    }
    MouseArea { id: area; anchors.fill: parent; hoverEnabled: true; onClicked: pill.clicked() }
}
