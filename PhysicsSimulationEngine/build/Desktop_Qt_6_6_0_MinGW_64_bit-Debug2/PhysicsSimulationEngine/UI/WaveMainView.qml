import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    objectName: "waveMainView"
    anchors.fill: parent
    color: "#0f1115"

    property string selectedTest: "surface2d"
    property bool render3D: false
    property bool compact: width < 760

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: root.compact ? 12 : 20
        spacing: root.compact ? 12 : 16

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: root.compact ? 86 : 92
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: root.compact ? 15 : 20
                spacing: 16

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 3

                    Text {
                        text: "PROPAGATION D’ONDES"
                        color: "#ffb45c"
                        font.family: "Bahnschrift"
                        font.pixelSize: 11
                        font.bold: true
                        font.letterSpacing: 2
                    }

                    Text {
                        text: "Ondes sur une surface"
                        color: "#f1f4f8"
                        font.family: "Bahnschrift"
                        font.pixelSize: root.compact ? 23 : 28
                        font.bold: true
                        elide: Text.ElideRight
                    }

                    Text {
                        visible: !root.compact
                        text: "Explorer une propagation 2D, une onde 1D ou leurs interférences"
                        color: "#8994a6"
                        font.family: "Segoe UI"
                        font.pixelSize: 13
                        elide: Text.ElideRight
                    }
                }

                ComboBox {
                    id: waveSelector
                    Layout.preferredWidth: root.compact ? 150 : 220
                    Layout.preferredHeight: 40
                    model: ["Surface 2D", "Onde 1D", "Interférences"]
                    currentIndex: 0
                    font.pixelSize: 13

                    contentItem: Text {
                        text: waveSelector.displayText
                        color: "#f1f4f8"
                        font.family: "Segoe UI"
                        font.pixelSize: 13
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 12
                        rightPadding: 28
                        elide: Text.ElideRight
                    }

                    background: Rectangle {
                        radius: 11
                        color: "#232938"
                        border.color: "#3a4257"
                        border.width: 1
                    }

                    onCurrentTextChanged: {
                        if (currentText === "Surface 2D")
                            root.selectedTest = "surface2d"
                        else if (currentText === "Onde 1D")
                            root.selectedTest = "wave1d"
                        else if (currentText === "Interférences")
                            root.selectedTest = "interference"
                    }
                }

                ComboBox {
                    id: waveRenderModeSelector
                    objectName: "waveRenderModeSelector"
                    Layout.preferredWidth: root.compact ? 105 : 130
                    Layout.preferredHeight: 40
                    enabled: root.selectedTest !== "wave1d"
                    model: ["2D", "3D"]
                    currentIndex: root.render3D ? 1 : 0
                    font.pixelSize: 13

                    contentItem: Text {
                        text: waveRenderModeSelector.displayText
                        color: waveRenderModeSelector.enabled ? "#f1f4f8" : "#596476"
                        font.family: "Segoe UI"
                        font.pixelSize: 13
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 12
                        rightPadding: 20
                    }

                    background: Rectangle {
                        radius: 11
                        color: "#232938"
                        border.color: waveRenderModeSelector.enabled ? "#3a4257" : "#252c37"
                        border.width: 1
                    }

                    onCurrentIndexChanged: root.render3D = currentIndex === 1
                }
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            Loader {
                anchors.fill: parent
                anchors.margins: root.compact ? 10 : 14
                source: root.selectedTest === "surface2d"
                        ? (root.render3D
                           ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Surface3DView.qml"
                           : "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Surface2DView.qml")
                        : root.selectedTest === "wave1d"
                          ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Wave1DView.qml"
                          : (root.render3D
                             ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/Interference3DView.qml"
                             : "qrc:/qt/qml/PhysicsSimulationEngine/UI/Wave/InterferenceView.qml")
            }
        }
    }
}
