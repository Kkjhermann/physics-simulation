import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    width: 1600
    height: 900
    color: "#0a0f1e"

    property bool addSourceMode: false

    Component.onDestruction: {
        if (typeof interferenceSimulation !== "undefined" && interferenceSimulation)
            interferenceSimulation.stop()
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        /*
        =========================
        PANEL CONTROLE
        =========================
        */
        Rectangle {
            Layout.preferredWidth: 380
            Layout.fillHeight: true
            radius: 18
            color: "#151c2f"
            border.color: "#2c3550"
            border.width: 1

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 20
                spacing: 18

                Text {
                    text: "Interference Lab (Real-Time)"
                    color: "white"
                    font.pixelSize: 28
                    font.bold: true
                }

                Rectangle { Layout.fillWidth: true; height: 1; color: "#2a3552" }

                /*
                WAVELENGTH
                */
                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: "Wavelength"
                        color: "white"
                        Layout.preferredWidth: 120
                    }

                    Slider {
                        Layout.fillWidth: true
                        from: 5
                        to: 30
                        value: interferenceSimulation.wavelength
                        onValueChanged: interferenceSimulation.wavelength = value
                    }

                    Text {
                        text: interferenceSimulation.wavelength.toFixed(1)
                        color: "#8ab4ff"
                        Layout.preferredWidth: 60
                    }
                }

                /*
                SPEED (nouveau)
                */
                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: "Speed"
                        color: "white"
                        Layout.preferredWidth: 120
                    }

                    Slider {
                        Layout.fillWidth: true
                        from: 0.1
                        to: 5
                        value: interferenceSimulation.speed
                        onValueChanged: interferenceSimulation.speed = value
                    }

                    Text {
                        text: interferenceSimulation.speed.toFixed(2)
                        color: "#8ab4ff"
                        Layout.preferredWidth: 60
                    }
                }

                Rectangle { Layout.fillWidth: true; height: 1; color: "#2a3552" }

                /*
                CONTROLES TEMPS REEL
                */
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 10

                    Button {
                        text: "▶ Start"
                        Layout.fillWidth: true
                        height: 45

                        background: Rectangle {
                            radius: 10
                            color: "#1e8e3e"
                        }

                        contentItem: Text {
                            text: parent.text
                            color: "white"
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        onClicked: interferenceSimulation.start()
                    }

                    Button {
                        text: "■ Stop"
                        Layout.fillWidth: true
                        height: 45

                        background: Rectangle {
                            radius: 10
                            color: "#d93025"
                        }

                        contentItem: Text {
                            text: parent.text
                            color: "white"
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        onClicked: interferenceSimulation.stop()
                    }
                }

                Rectangle { Layout.fillWidth: true; height: 1; color: "#2a3552" }

                /*
                SOURCES
                */
                Button {
                    text: "Add Source"
                    Layout.fillWidth: true

                    background: Rectangle {
                        radius: 10
                        color: "#2962ff"
                    }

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

                    background: Rectangle {
                        radius: 10
                        color: "#ff6d00"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: interferenceSimulation.clearSources()
                }

                Button {
                    text: "Reset"
                    Layout.fillWidth: true

                    background: Rectangle {
                        radius: 10
                        color: "#5f6368"
                    }

                    contentItem: Text {
                        text: parent.text
                        color: "white"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }

                    onClicked: {
                        interferenceSimulation.stop()
                        interferenceSimulation.clearSources()
                    }
                }

                Text {
                    text: addSourceMode
                          ? "Click to place a source"
                          : "Multiple sources → interference patterns"
                    color: addSourceMode ? "#00ffaa" : "#9aa4c0"
                    wrapMode: Text.WordWrap
                }

                Item { Layout.fillHeight: true }
            }
        }

        /*
        =========================
        SIMULATION VIEW
        =========================
        */
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            radius: 18
            color: "#0f1728"
            border.color: "#2c3550"
            border.width: 1

            Canvas {
                id: canvas
                anchors.fill: parent

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    var w = interferenceSimulation.width
                    var h = interferenceSimulation.height

                    var cellW = width / w
                    var cellH = height / h

                    for (var y = 0; y < h; y++) {
                        for (var x = 0; x < w; x++) {

                            var v = interferenceSimulation.get(y * w + x)

                            // meilleure normalisation dynamique
                            var intensity = 0.5 + v * 0.15

                            intensity = Math.max(0, Math.min(1, intensity))

                            ctx.fillStyle = Qt.rgba(
                                intensity,
                                intensity * 0.8,
                                1.0,
                                1.0
                            )

                            ctx.fillRect(
                                x * cellW,
                                y * cellH,
                                cellW,
                                cellH
                            )
                        }
                    }
                }

                Connections {
                    target: interferenceSimulation
                    function onDataChanged() {
                        canvas.requestPaint()
                    }
                }
            }

            /*
            CLICK SOURCES
            */
            MouseArea {
                anchors.fill: parent

                onPressed: {
                    if (!addSourceMode)
                        return

                    var x = Math.floor(mouse.x / (width / interferenceSimulation.width))
                    var y = Math.floor(mouse.y / (height / interferenceSimulation.height))

                    interferenceSimulation.addSource(x, y)

                    addSourceMode = false
                }
            }

            /*
            HUD
            */
            Text {
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: 15

                text: addSourceMode ? "CLICK TO ADD SOURCE" : ""
                color: "#00ffaa"
                font.bold: true
                font.pixelSize: 16
            }
        }
    }
}
