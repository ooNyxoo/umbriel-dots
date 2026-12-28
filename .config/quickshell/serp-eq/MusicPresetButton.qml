import QtQuick
import QtQuick.Layouts

PillButton {
    required property var root
    property string name: ""
    Layout.fillWidth: true
    Layout.preferredWidth: 1
    implicitHeight: root.s(28)
    label: name
    on: !!root.eqData && root.eqData.preset === name
    onClicked: root.applyPresetOptimistically(name)
}
