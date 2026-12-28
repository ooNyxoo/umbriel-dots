import QtQuick
import QtQuick.Layouts

Rectangle {
    id: panel
    implicitWidth: 460
    implicitHeight: 330
    radius: 16
    color: ThemeBackend.base
    border.color: ThemeBackend.surface0

    EqState {
        id: state
        property real introEqSliders: 0
        property real introPresets: 0
        NumberAnimation on introEqSliders { from: 0; to: 1; duration: 860; easing.type: Easing.OutExpo }
        NumberAnimation on introPresets { from: 0; to: 1; duration: 810; easing.type: Easing.OutBack; easing.overshoot: 0.8 }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 12

        RowLayout {
            Layout.fillWidth: true
            spacing: 8
            Text {
                Layout.fillWidth: true
                text: "Equaliser"
                color: ThemeBackend.text
                font.family: ThemeBackend.fontFamily
                font.pixelSize: 16
                font.bold: true
            }
            PillButton {
                label: "Dynamic"
                on: !!state.eqData.dyneq
                onClicked: state.setAudioFlag("dyneq", !state.eqData.dyneq)
            }
            PillButton {
                label: "Apply"
                on: !!state.eqData.pending
                onClicked: {
                    if (!state.eqData.pending) return;
                    var t = Object.assign({}, state.eqData);
                    t.pending = false;
                    state.eqData = t;
                    state.savedEqData = Object.assign({}, t);
                    state.lastEqUpdate = Date.now();
                    state.triggerEqLightning();
                    state.execEq(["apply"]);
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            MusicEqView { root: state }
        }
    }
}
