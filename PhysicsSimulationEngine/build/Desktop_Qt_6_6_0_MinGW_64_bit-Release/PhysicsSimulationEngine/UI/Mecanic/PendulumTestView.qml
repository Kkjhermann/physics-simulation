import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "qrc:/qt/qml/PhysicsSimulationEngine/UI/Object"
Rectangle {
    width: 1400
    height: 800
    color: "#0f1115"

    RowLayout {
        anchors.fill: parent
        spacing: 20
        anchors.margins: 20

        /*
            ========================
            LEFT CONTROL PANEL
            ========================
        */
        Rectangle {
            id: rect_settings
            Layout.preferredWidth: 420
            Layout.fillHeight: true
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 20

                Text {
                    text: "Simulation Controls"
                    color: "white"
                    font.pixelSize: 28
                    font.bold: true
                    font.family: "Segoe UI"
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 14
                    color: "#232938"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 18

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Length"
                                color: "white"
                                font.pixelSize: 18
                                font.family: "Segoe UI"
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 50
                                to: 400
                                stepSize: 1
                                value: simulationMecanic.length
                                onValueChanged: simulationMecanic.length = value
                            }

                            Text {
                                text: simulationMecanic.length.toFixed(0) + " px"
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Angle"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: -180
                                to: 180
                                stepSize: 1
                                value: simulationMecanic.angle
                                onValueChanged: simulationMecanic.angle = value
                            }

                            Text {
                                text: simulationMecanic.angle.toFixed(2) + "°"
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Mass"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 1
                                to: 50
                                stepSize: 1
                                value: simulationMecanic.mass
                                onValueChanged: simulationMecanic.mass = value
                            }

                            Text {
                                text: simulationMecanic.mass.toFixed(2) + " Kg"
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Gravity"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 0
                                to: 20
                                stepSize: 0.1
                                value: simulationMecanic.gravity
                                onValueChanged: simulationMecanic.gravity = value
                            }

                            Text {
                                text: simulationMecanic.gravity.toFixed(2) + " m/s²"
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Damping"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 0
                                to: 1
                                stepSize: 0.01
                                value: simulationMecanic.damping
                                onValueChanged: simulationMecanic.damping = value
                            }

                            Text {
                                text: simulationMecanic.damping.toFixed(2)
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Velocity"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 100
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: -10
                                to: 10
                                stepSize: 0.1
                                value: simulationMecanic.angularVelocity
                                onValueChanged: simulationMecanic.angularVelocity = value
                            }

                            Text {
                                text: simulationMecanic.angularVelocity.toFixed(2)
                                color: "#8ab4ff"
                                font.pixelSize: 16
                                font.bold: true
                                Layout.preferredWidth: 100
                            }
                        }

                        Item {
                            Layout.fillHeight: true
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 15

                            Button {
                                text: "▶ Start"
                                Layout.fillWidth: true
                                height: 50

                                background: Rectangle {
                                    radius: 12
                                    color: "#1e8e3e"
                                    border.color: "#34a853"
                                    border.width: 1
                                }

                                contentItem: Text {
                                    text: parent.text
                                    color: "white"
                                    font.pixelSize: 18
                                    font.bold: true
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }

                                onClicked: simulationMecanic.start()
                            }

                            Button {
                                text: "■ Stop"
                                Layout.fillWidth: true
                                height: 50

                                background: Rectangle {
                                    radius: 12
                                    color: "#d93025"
                                    border.color: "#ea4335"
                                    border.width: 1
                                }

                                contentItem: Text {
                                    text: parent.text
                                    color: "white"
                                    font.pixelSize: 18
                                    font.bold: true
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }

                                onClicked: simulationMecanic.stop()
                            }
                        }
                    }
                }
            }
        }

        /*
            ========================
            RIGHT SIMULATION VIEW
            ========================
        */
        Rectangle {
            id: rect_view
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#1b1f2a"
            border.color: "#2c3344"
            border.width: 1

            Rectangle {
                id: renderModePanel
                width: 220
                height: 46
                z: 2
                radius: 12
                color: "#232938"
                border.color: "#3a4257"
                border.width: 1

                anchors.top: parent.top
                anchors.left: parent.left
                anchors.margins: 20

                ComboBox {
                    id: renderModeSelector
                    objectName: "pendulumRenderModeSelector"
                    anchors.fill: parent
                    anchors.margins: 4
                    currentIndex: 1

                    model: ["Vue 2D", "Vue 3D"]

                    background: Rectangle {
                        radius: 10
                        color: "#232938"
                    }

                    contentItem: Text {
                        text: renderModeSelector.displayText
                        color: "white"
                        font.pixelSize: 16
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 12
                    }
                }
            }

            Loader {
                id: pendulumSceneLoader
                anchors.fill: parent
                anchors.margins: 20
                asynchronous: false
                sourceComponent: renderModeSelector.currentIndex === 0
                                 ? pendulum2DScene
                                 : pendulum3DScene
            }

            Component {
                id: pendulum2DScene

                Item {
                id: sceneRoot
                anchors.fill: parent

                Rectangle {
                    anchors.fill: parent
                    radius: 12
                    color: "#151922"
                    z: -1
                }

                property real pivotX: width / 2
                property real pivotY: 80

                property real angleRad:
                    simulationMecanic.angle * Math.PI / 180

                property real bobX:
                    pivotX + simulationMecanic.length * Math.sin(angleRad)

                property real bobY:
                    pivotY + simulationMecanic.length * Math.cos(angleRad)

                /*
                    Pivot
                */
                Rectangle {
                    width: 12
                    height: 12
                    radius: 6
                    color: "#ffffff"
                    border.color: "#5f9cff"
                    border.width: 1

                    x: sceneRoot.pivotX - width / 2
                    y: sceneRoot.pivotY - height / 2
                }

                /*
                    Rope
                */
                Rectangle {
                    width: 4
                    height: simulationMecanic.length
                    color: "#dfe6ee"
                    opacity: 0.95
                    radius: 2

                    x: sceneRoot.pivotX - width / 2
                    y: sceneRoot.pivotY

                    transform: Rotation {
                        origin.x: 2
                        origin.y: 0
                        angle: -simulationMecanic.angle
                    }
                }

                /*
                    Mass
                */
                Rectangle {
                    id: mass
                    width: 40
                    height: 40
                    radius: 20
                    color: "#ffffff"
                    border.color: "#5f9cff"
                    border.width: 2

                    x: sceneRoot.bobX - width / 2
                    y: sceneRoot.bobY - height / 2

                    MouseArea {
                        anchors.fill: parent
                        enabled: !simulationMecanic.running

                        onPositionChanged: {
                            let cx = mass.x + mass.width / 2
                            let cy = mass.y + mass.height / 2

                            let dx = cx - sceneRoot.pivotX
                            let dy = cy - sceneRoot.pivotY

                            simulationMecanic.angle =
                                    Math.atan2(dx, dy) * 180 / Math.PI
                        }
                    }
                }

                /*
                    Gravity vector
                */
                VectorArrow {
                    x: 60
                    y: 60
                    arrowLength: 50
                    arrowAngle: 90
                    arrowColor: "#ff4d4d"
                    showLabel: true
                    labelText: "g = " + simulationMecanic.gravity.toFixed(2)
                }

                /*
                    Angular velocity vector
                */
                VectorArrow {
                    x: mass.x + mass.width / 2
                    y: mass.y + mass.height / 2 - 10
                    arrowLength: Math.abs(simulationMecanic.angularVelocity) * 10
                    arrowAngle: simulationMecanic.angularVelocity >= 0 ? 0 : 180
                    arrowColor: "#9a90ff"
                    showLabel: true
                    labelText: "ω = " + simulationMecanic.angularVelocity.toFixed(2)
                }
                VectorArrow {
                    x: mass.x + mass.width / 2
                    y: mass.y + mass.height / 2 - 10

                    arrowLength: simulationMecanic.weight
                    arrowAngle: 90
                    arrowColor: "#ff4d4d"
                    showLabel: true
                    labelText: "P"
                }
                VectorArrow {
                    x: mass.x + mass.width / 2
                    y: mass.y + mass.height / 2 - 10

                    arrowLength: simulationMecanic.tension
                    arrowAngle: -simulationMecanic.angle - 90
                    arrowColor: "#4a90ff"
                    showLabel: true
                    labelText: "T"
                }
                VectorArrow {
                    x: mass.x + mass.width / 2
                    y: mass.y + mass.height / 2 - 10

                    arrowLength: Math.abs(simulationMecanic.tangentialForce)
                    arrowAngle: simulationMecanic.angle > 0
                                ? -simulationMecanic.angle
                                : 180 - simulationMecanic.angle

                    arrowColor: "#66d9a3"
                    showLabel: true
                    labelText: "Ft"
                }
                }
            }

            Component {
                id: pendulum3DScene

                Pendulum3DView {
                    anchors.fill: parent
                }
            }

            Rectangle {
                width: 260
                height: 180
                radius: 14
                color: "#232938"
                border.color: "#2c3344"
                border.width: 1

                anchors.top: parent.top
                anchors.right: parent.right
                anchors.margins: 20

                Column {
                    anchors.fill: parent
                    anchors.margins: 15
                    spacing: 8

                    Text {
                        text: "Forces"
                        color: "white"
                        font.pixelSize: 22
                        font.bold: true
                    }

                    Text {
                        text: "Weight: " + simulationMecanic.weight.toFixed(2) + " N"
                        color: "#ff6b6b"
                    }

                    Text {
                        text: "Tension: " + simulationMecanic.tension.toFixed(2) + " N"
                        color: "#8ab4ff"
                    }

                    Text {
                        text: "Tangential: " + simulationMecanic.tangentialForce.toFixed(2) + " N"
                        color: "#66d9a3"
                    }

                    Text {
                        text: "Damping: " + simulationMecanic.dampingForce.toFixed(2)
                        color: "#f7c948"
                    }
                }
            }
        }
    }
}
