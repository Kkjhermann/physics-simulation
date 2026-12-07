import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    anchors.fill: parent
    color: "#0f1115"

    property string selectedTest: "pendulum"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        /*
            ========================
            HEADER PANEL
            ========================
        */
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 90
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 20

                Column {
                    spacing: 4

                    Text {
                        text: "Mechanical Tests"
                        color: "white"
                        font.pixelSize: 30
                        font.bold: true
                        font.family: "Segoe UI"
                    }

                    Text {
                        text: "Choose a simulation model"
                        color: "#8a94a6"
                        font.pixelSize: 14
                        font.family: "Segoe UI"
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    width: 240
                    height: 46
                    radius: 12
                    color: "#232938"
                    border.color: "#3a4257"
                    border.width: 1

                    ComboBox {
                        id: testSelector
                        anchors.fill: parent
                        anchors.margins: 4

                        model: [
                            "Pendulum Test",
                            "Spring Test"
                        ]

                        font.pixelSize: 16

                        background: Rectangle {
                            radius: 10
                            color: "#232938"
                        }

                        contentItem: Text {
                            text: testSelector.displayText
                            color: "white"
                            font.pixelSize: 16
                            verticalAlignment: Text.AlignVCenter
                            leftPadding: 12
                        }

                        onCurrentTextChanged: {
                            if (currentText === "Pendulum Test")
                                selectedTest = "pendulum"
                            else
                                selectedTest = "spring"
                        }
                    }
                }
            }
        }

        /*
            ========================
            MAIN SIMULATION PANEL
            ========================
        */
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 15
                spacing: 15

                /*
                    Small top info bar
                */
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                    radius: 12
                    color: "#232938"

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 15

                        Text {
                            text: selectedTest === "pendulum"
                                  ? "Pendulum Simulation"
                                  : "Spring Simulation"
                            color: "white"
                            font.pixelSize: 20
                            font.bold: true
                        }

                        Item {
                            Layout.fillWidth: true
                        }

                        Text {
                            text: "Status: Ready"
                            color: "#66d9a3"
                            font.pixelSize: 14
                        }
                    }
                }

                /*
                    Simulation content
                */
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 14
                    color: "#151922"
                    border.color: "#2c3344"
                    border.width: 1

                    Loader {
                        anchors.fill: parent
                        anchors.margins: 10

                        source: selectedTest === "pendulum"
                                ? "qrc:/qt/qml/PhysicsSimulationEngine/UI/Mecanic/PendulumTestView.qml"
                                : "qrc:/qt/qml/PhysicsSimulationEngine/UI/Mecanic/SpringTestView.qml"
                    }
                }
            }
        }
    }
}
