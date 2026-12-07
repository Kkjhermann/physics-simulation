import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    anchors.fill: parent
    color: "#0f1115"

    property string selectedSimulation: "freefall"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        /*
            ========================
            HEADER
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
                        text: "Kinematic Simulations"
                        color: "white"
                        font.pixelSize: 30
                        font.bold: true
                    }

                    Text {
                        text: "Choose a motion model"
                        color: "#8a94a6"
                        font.pixelSize: 14
                    }
                }

                Item {
                    Layout.fillWidth: true
                }

                Rectangle {
                    Layout.preferredWidth: 240
                    Layout.preferredHeight: 46
                    radius: 12
                    color: "#232938"
                    border.color: "#3a4257"
                    border.width: 1

                    ComboBox {
                        id: simulationSelector
                        anchors.fill: parent
                        anchors.margins: 4

                        model: [
                            "Free Fall"
                        ]

                        background: Rectangle {
                            radius: 10
                            color: "#232938"
                        }

                        contentItem: Text {
                            text: simulationSelector.displayText
                            color: "white"
                            font.pixelSize: 16
                            verticalAlignment: Text.AlignVCenter
                            leftPadding: 12
                        }

                        onCurrentTextChanged: {
                            root.selectedSimulation = "freefall"
                        }
                    }
                }
            }
        }

        /*
            ========================
            MAIN PANEL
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

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                    radius: 12
                    color: "#232938"

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 15

                        Text {
                            text:
                                "Free Fall"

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

                        source:
                            "qrc:/qt/qml/PhysicsSimulationEngine/UI/Kinematic/FreeFallView.qml"
                    }
                }
            }
        }
    }
}
