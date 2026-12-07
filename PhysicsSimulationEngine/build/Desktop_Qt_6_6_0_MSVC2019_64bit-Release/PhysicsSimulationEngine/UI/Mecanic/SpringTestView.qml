import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Shapes 1.15
import "qrc:/qt/qml/PhysicsSimulationEngine/UI/Object"

Rectangle {
    width: 1400
    height: 800
    color: "#0f1115"

    RowLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        /*
            =========================
            LEFT CONTROL PANEL
            =========================
        */
        Rectangle {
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
                    text: "Spring Controls"
                    color: "white"
                    font.pixelSize: 28
                    font.bold: true
                }

                function sliderRow(labelText, min, max, bindValue, callback, unit) {
                    return 0
                }

                ColumnLayout {
                    spacing: 18
                    Layout.fillWidth: true

                    // SPRING CONSTANT
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Stiffness"
                            color: "white"
                            Layout.preferredWidth: 110
                        }

                        Slider {
                            Layout.fillWidth: true
                            from: 1
                            to: 100
                            value: springSimulation.stiffness
                            onValueChanged: springSimulation.stiffness = value
                        }

                        Text {
                            text: springSimulation.stiffness.toFixed(1)
                            color: "#8ab4ff"
                            Layout.preferredWidth: 70
                        }
                    }

                    // MASS
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Mass"
                            color: "white"
                            Layout.preferredWidth: 110
                        }

                        Slider {
                            Layout.fillWidth: true
                            from: 0.5
                            to: 20
                            value: springSimulation.mass
                            onValueChanged: springSimulation.mass = value
                        }

                        Text {
                            text: springSimulation.mass.toFixed(1) + " kg"
                            color: "#8ab4ff"
                            Layout.preferredWidth: 70
                        }
                    }

                    // DAMPING
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Damping"
                            color: "white"
                            Layout.preferredWidth: 110
                        }

                        Slider {
                            Layout.fillWidth: true
                            from: 0
                            to: 5
                            value: springSimulation.damping
                            onValueChanged: springSimulation.damping = value
                        }

                        Text {
                            text: springSimulation.damping.toFixed(2)
                            color: "#8ab4ff"
                            Layout.preferredWidth: 70
                        }
                    }

                    // GRAVITY
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Gravity"
                            color: "white"
                            Layout.preferredWidth: 110
                        }

                        Slider {
                            Layout.fillWidth: true
                            from: 0
                            to: 20
                            value: springSimulation.gravity
                            onValueChanged: springSimulation.gravity = value
                        }

                        Text {
                            text: springSimulation.gravity.toFixed(1)
                            color: "#8ab4ff"
                            Layout.preferredWidth: 70
                        }
                    }

                    // REST LENGTH
                    RowLayout {
                        Layout.fillWidth: true

                        Text {
                            text: "Rest Length"
                            color: "white"
                            Layout.preferredWidth: 110
                        }

                        Slider {
                            Layout.fillWidth: true
                            from: 80
                            to: 300
                            value: springSimulation.restLength
                            onValueChanged: springSimulation.restLength = value
                        }

                        Text {
                            text: springSimulation.restLength.toFixed(0) + " px"
                            color: "#8ab4ff"
                            Layout.preferredWidth: 70
                        }
                    }
                }

                Item {
                    Layout.fillHeight: true
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    Button {
                        text: "▶ Start"
                        Layout.fillWidth: true
                        onClicked: springSimulation.start()
                    }

                    Button {
                        text: "■ Stop"
                        Layout.fillWidth: true
                        onClicked: springSimulation.stop()
                    }

                    Button {
                        text: "↺ Reset"
                        Layout.fillWidth: true
                        onClicked: springSimulation.reset()
                    }
                }
            }
        }

        /*
            =========================
            RIGHT SIMULATION VIEW
            =========================
        */
        Rectangle {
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
                    objectName: "springRenderModeSelector"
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
                id: springSceneLoader
                anchors.fill: parent
                anchors.margins: 20
                asynchronous: false
                sourceComponent: renderModeSelector.currentIndex === 0
                                 ? spring2DScene
                                 : spring3DScene
            }

            Component {
                id: spring2DScene

                Item {
                id: sceneRoot
                anchors.fill: parent

                property real pivotX: width / 2
                property real pivotY: 50
                // Backend position is the pivot-to-mass-centre distance in px.

                Rectangle {
                    anchors.fill: parent
                    radius: 12
                    color: "#151922"
                }

                /*
                    FIXED POINT
                */
                Rectangle {
                    width: 16
                    height: 16
                    radius: 8
                    color: "white"

                    x: sceneRoot.pivotX - width/2
                    y: sceneRoot.pivotY - height/2
                }

                /*
                    REALISTIC SPRING
                */
                Shape {
                    anchors.fill: parent

                    ShapePath {
                        strokeColor: "#dfe6ee"
                        strokeWidth: 4
                        fillColor: "transparent"

                        startX: sceneRoot.pivotX
                        startY: sceneRoot.pivotY

                        PathLine {
                            x: sceneRoot.pivotX
                            y: sceneRoot.pivotY + 20
                        }

                        PathPolyline {
                            path: {
                                var pts = []
                                var coils = 14
                                var amplitude = 25
                                var springEndY = sceneRoot.pivotY + springSimulation.position
                                var len = Math.max(0, springEndY - (sceneRoot.pivotY + 20))
                                var step = len / coils

                                for (var i = 0; i <= coils; i++) {
                                    pts.push(Qt.point(
                                        sceneRoot.pivotX +
                                        (i % 2 === 0 ? -amplitude : amplitude),
                                         sceneRoot.pivotY + 20 + i * step
                                    ))
                                }
                                return pts
                            }
                        }

                        PathLine {
                            x: sceneRoot.pivotX
                            y: sceneRoot.pivotY + springSimulation.position
                        }
                    }
                }

                /*
                    MASS
                */
                Rectangle {
                    id: massBlock
                    width: 80
                    height: 80
                    radius: 16
                    color: "#ffffff"
                    border.color: "#5f9cff"
                    border.width: 2

                    x: sceneRoot.pivotX - width / 2
                    y: sceneRoot.pivotY + springSimulation.position - height / 2

                    MouseArea {
                        anchors.fill: parent
                        enabled: !springSimulation.running

                        drag.target: parent
                        drag.axis: Drag.YAxis

                        onPositionChanged: {
                            springSimulation.position = massBlock.y + massBlock.height / 2 - sceneRoot.pivotY
                        }
                    }
                }

                /*
                    WEIGHT VECTOR
                */
                VectorArrow {
                    x: massBlock.x + massBlock.width / 2
                    y: massBlock.y + massBlock.height / 2

                    visible: Math.abs(springSimulation.weightForce) > 0.000001
                    arrowLength: Math.abs(springSimulation.weightForce) * 2
                    arrowAngle: 90
                    arrowColor: "#ff4d4d"
                    showLabel: true
                    labelText: "P"
                }

                /*
                    SPRING FORCE VECTOR
                */
                VectorArrow {
                    x: massBlock.x + massBlock.width / 2
                    y: massBlock.y + massBlock.height / 2

                    visible: Math.abs(springSimulation.springForce) > 0.000001
                    arrowLength: Math.abs(springSimulation.springForce) * 2
                    arrowAngle: springSimulation.springForce >= 0 ? 90 : 270
                    arrowColor: "#4a90ff"
                    showLabel: true
                    labelText: "Fs"
                }

                /*
                    DAMPING VECTOR
                */
                VectorArrow {
                    x: massBlock.x + massBlock.width / 2 + 60
                    y: massBlock.y + massBlock.height / 2

                    visible: Math.abs(springSimulation.dampingForce) > 0.000001
                    arrowLength: Math.abs(springSimulation.dampingForce) * 2
                    arrowAngle: springSimulation.dampingForce >= 0 ? 90 : 270
                    arrowColor: "#66d9a3"
                    showLabel: true
                    labelText: "Fd"
                }
                }
            }

            Component {
                id: spring3DScene

                Spring3DView {
                    anchors.fill: parent
                }
            }

            /*
                =========================
                TOP RIGHT DASHBOARD
                =========================
            */
            Rectangle {
                width: 280
                height: 200
                radius: 14
                color: "#232938"
                border.color: "#2c3344"
                border.width: 1

                anchors.top: parent.top
                anchors.right: parent.right
                anchors.margins: 20

                Column {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 10

                    Text {
                        text: "Spring Dashboard"
                        color: "white"
                        font.pixelSize: 22
                        font.bold: true
                    }

                    Text {
                        text: "Position: " +
                              springSimulation.position.toFixed(2)
                        color: "#ffffff"
                    }

                    Text {
                        text: "Velocity: " +
                              springSimulation.velocity.toFixed(2)
                        color: "#9a90ff"
                    }

                    Text {
                        text: "Weight: " +
                              springSimulation.weightForce.toFixed(2) + " N"
                        color: "#ff6b6b"
                    }

                    Text {
                        text: "Spring: " +
                              springSimulation.springForce.toFixed(2) + " N"
                        color: "#8ab4ff"
                    }

                    Text {
                        text: "Damping: " +
                              springSimulation.dampingForce.toFixed(2) + " N"
                        color: "#66d9a3"
                    }
                }
            }
        }
    }
}
