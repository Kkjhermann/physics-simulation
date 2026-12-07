import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    width: 1600
    height: 900
    color: "#0b1020"

    property bool addSourceMode: false

    RowLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // =========================
        // LEFT PANEL
        // =========================
        Rectangle {
            Layout.preferredWidth: 420
            Layout.fillHeight: true
            radius: 18
            color: "#151c2f"
            border.color: "#2a3552"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 20

                Text {
                    text: "Wave Physics"
                    color: "white"
                    font.pixelSize: 28
                    font.bold: true
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 14
                    color: "#1d263d"

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 18

                        // AMPLITUDE
                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Amplitude"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 120
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 0.5
                                to: 8
                                value: waveSimulation.amplitude
                                onValueChanged: waveSimulation.amplitude = value
                            }

                            Text {
                                text: waveSimulation.amplitude.toFixed(2)
                                color: "#8ab4ff"
                                Layout.preferredWidth: 70
                            }
                        }

                        // FREQUENCY
                        RowLayout {
                            Layout.fillWidth: true

                            Text {
                                text: "Frequency"
                                color: "white"
                                font.pixelSize: 18
                                Layout.preferredWidth: 120
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 0.05
                                to: 0.5
                                value: waveSimulation.frequency
                                onValueChanged: waveSimulation.frequency = value
                            }

                            Text {
                                text: waveSimulation.frequency.toFixed(2)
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
                                font.pixelSize: 18
                                Layout.preferredWidth: 120
                            }

                            Slider {
                                Layout.fillWidth: true
                                from: 0.95
                                to: 1.0
                                value: waveSimulation.damping
                                onValueChanged: waveSimulation.damping = value
                            }

                            Text {
                                text: waveSimulation.damping.toFixed(3)
                                color: "#8ab4ff"
                                Layout.preferredWidth: 70
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 1
                            color: "#2a3552"
                        }

                        Button {
                            text: "▶ Start"
                            Layout.fillWidth: true
                            height: 50
                            background: Rectangle { radius: 12; color: "#1e8e3e" }
                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: waveSimulation.start()
                        }

                        Button {
                            text: "Reset Field"
                            Layout.fillWidth: true
                            height: 50

                            background: Rectangle {
                                radius: 12
                                color: "#ffb020"   // couleur différente mais harmonisée
                            }

                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                font.pixelSize: 18
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }

                            onClicked: waveSimulation.reset()
                        }

                        Button {
                            text: "■ Stop"
                            Layout.fillWidth: true
                            height: 50
                            background: Rectangle { radius: 12; color: "#d93025" }
                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: waveSimulation.stop()
                        }

                        Button {
                            text: "+ Add Source"
                            Layout.fillWidth: true
                            height: 50
                            background: Rectangle { radius: 12; color: "#2962ff" }
                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: addSourceMode = true
                        }

                        Button {
                            text: "Clear Sources"
                            Layout.fillWidth: true
                            height: 50
                            background: Rectangle { radius: 12; color: "#5f6368" }
                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            onClicked: waveSimulation.clearSources()
                        }

                        Item { Layout.fillHeight: true }
                    }
                }
            }
        }

        // =========================
        // SIMULATION VIEW
        // =========================
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#0f1728"
            border.color: "#3a4a6a"
            border.width: 2

            // ===== CUVE (PAROIS VISIBLES) =====
            Rectangle {
                anchors.fill: parent
                anchors.margins: 6
                radius: 14
                color: "transparent"
                border.width: 2
                border.color: "#5f9cff"
                opacity: 0.25
            }

            // glow interne
            Rectangle {
                anchors.fill: parent
                anchors.margins: 10
                radius: 14
                color: "transparent"
                border.width: 1
                border.color: "#8ab4ff"
                opacity: 0.12
            }

            // gradient fond eau
            Rectangle {
                anchors.fill: parent
                radius: 18
                z: -1
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#0f1a2f" }
                    GradientStop { position: 1.0; color: "#070b14" }
                }
            }

            Canvas {
                id: canvas
                anchors.fill: parent
                anchors.margins: 15
                antialiasing: true

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    var w = waveSimulation.width
                    var h = waveSimulation.height

                    var cellW = width / w
                    var cellH = height / h

                    for (var y = 0; y < h; y++) {
                        for (var x = 0; x < w; x++) {

                            var v = waveSimulation.get(y * w + x)

                            var blue = Math.max(0, Math.min(1, 0.65 + v * 0.09))
                            var green = Math.max(0, Math.min(1, 0.25 + v * 0.05))

                            ctx.fillStyle = Qt.rgba(0.05, green, blue, 1.0)

                            ctx.fillRect(
                                x * cellW,
                                y * cellH,
                                cellW,
                                cellH
                            )
                        }
                    }

                    // bordures internes visibles (réflexion)
                    ctx.fillStyle = "rgba(140,190,255,0.10)"

                    ctx.fillRect(0, 0, width, 2)
                    ctx.fillRect(0, height - 2, width, 2)
                    ctx.fillRect(0, 0, 2, height)
                    ctx.fillRect(width - 2, 0, 2, height)
                }

                Connections {
                    target: waveSimulation
                    function onDataChanged() {
                        canvas.requestPaint()
                    }
                }
            }

            MouseArea {
                anchors.fill: parent

                function handle(mouse) {
                    if (!addSourceMode)
                        return

                    var x = Math.floor(mouse.x / (width / waveSimulation.width))
                    var y = Math.floor(mouse.y / (height / waveSimulation.height))

                    waveSimulation.addSource(x, y)
                    addSourceMode = false
                }

                onPressed: function(mouse) {
                    handle(mouse)
                }
            }

            Text {
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.margins: 15
                text: addSourceMode ? "CLICK TO ADD SOURCE" : ""
                color: "#00ffaa"
                font.pixelSize: 18
                font.bold: true
            }
        }
    }
}
