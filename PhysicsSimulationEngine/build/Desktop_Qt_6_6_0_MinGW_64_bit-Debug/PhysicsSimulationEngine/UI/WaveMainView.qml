import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    anchors.fill: parent
    color: "#0f1115"

    property string selectedTest: "wave1d"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        /*
            ========================
            TOP HEADER
            ========================
        */
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 80
            radius: 16
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: 20

                Text {
                    text: "Wave Simulations"
                    color: "white"
                    font.pixelSize: 28
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                ComboBox {
                    id: waveSelector
                    width: 260

                    model: [
                        "1D Wave",
                        "3D Surface Wave",
                        "Interference",
                        "Standing Wave"
                    ]

                    onCurrentTextChanged: {
                        switch(currentText) {
                        case "1D Wave":
                            selectedTest = "wave1d"
                            break
                        case "3D Surface Wave":
                            selectedTest = "wave3d"
                            break
                        case "Interference":
                            selectedTest = "interference"
                            break
                        case "Standing Wave":
                            selectedTest = "standing"
                            break
                        }
                    }
                }
            }
        }

        /*
            ========================
            SIMULATION CONTAINER
            ========================
        */
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            Loader {
                anchors.fill: parent
                anchors.margins: 15

                source:
                    selectedTest === "wave1d"
                    ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Wave1DView.qml"
                    : selectedTest === "wave3d"
                      ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Wave3DView.qml"
                      : selectedTest === "interference"
                        ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/InterferenceView.qml"
                        : "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/StandingWaveView.qml"
            }
        }
    }
}
