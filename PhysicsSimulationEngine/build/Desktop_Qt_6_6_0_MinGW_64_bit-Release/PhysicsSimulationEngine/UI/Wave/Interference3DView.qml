import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: interference3dView
    objectName: "interference3dView"

    color: "transparent"
    clip: true

    property var simulation: (typeof interferenceSimulation !== "undefined")
                              ? interferenceSimulation : null
    property bool addSourceMode: false
    property int parameterRevision: 0
    property int gridColumns: simulation ? Math.max(1, Number(simulation.width)) : 200
    property int gridRows: simulation ? Math.max(1, Number(simulation.height)) : 120
    property real wavelengthValue: simulation ? Number(simulation.wavelength) : 10
    property real speedValue: simulation ? Number(simulation.speed) : 1
    property real cellWorldSize: 0.03
    property real fieldWidthWorld: Math.max(1, gridColumns * cellWorldSize)
    property real fieldHeightWorld: Math.max(1, gridRows * cellWorldSize)
    property real cameraDistance: Math.max(7.0,
                                           Math.max(fieldWidthWorld, fieldHeightWorld) * 1.7 + 2.5)

    function clamp(value, minimum, maximum) {
        return Math.max(minimum, Math.min(maximum, value))
    }

    function setParameter(name, value) {
        if (simulation && typeof simulation[name] !== "undefined")
            simulation[name] = Number(value)
    }

    function fieldValue(index) {
        if (!simulation || typeof simulation.get !== "function")
            return 0
        var value = Number(simulation.get(index))
        return isFinite(value) ? value : 0
    }

    function interferenceColor(value) {
        var intensity = clamp(0.5 + Number(value) * 0.15, 0, 1)
        return Qt.rgba(intensity, intensity * 0.8, 1.0, 1)
    }

    function requestFieldPaint() {
        fieldCanvas.requestPaint()
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 12

            Rectangle {
                Layout.preferredWidth: 270
                Layout.fillHeight: true
                radius: 15
                color: "#151c2f"
                border.color: "#2c3550"
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 8

                    Text {
                        text: "INTERFÉRENCES 3D"
                        color: "#ffb45c"
                        font.family: "Bahnschrift"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.5
                    }

                    Text {
                        text: "Interference Lab"
                        color: "#f1f4f8"
                        font.pixelSize: 21
                        font.bold: true
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Button {
                            id: interferenceStartButton
                            Layout.fillWidth: true
                            text: "Démarrer"
                            enabled: simulation && !simulation.running
                            onClicked: if (simulation) simulation.start()
                        }

                        Button {
                            id: interferencePauseButton
                            Layout.fillWidth: true
                            text: "Pause"
                            enabled: simulation && simulation.running
                            onClicked: if (simulation) simulation.stop()
                        }
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "Reset"
                        enabled: Boolean(simulation)
                        onClicked: {
                            if (!simulation)
                                return
                            simulation.stop()
                            simulation.clearSources()
                        }
                    }

                    Rectangle { Layout.fillWidth: true; height: 1; color: "#2a3552" }

                    Text { text: "PARAMÈTRES"; color: "#9aa4c0"; font.pixelSize: 10; font.bold: true }
                    Text { text: "Longueur d’onde  " + wavelengthValue.toFixed(1); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: wavelengthSlider
                        Layout.fillWidth: true
                        from: 5; to: 30; stepSize: 0.1
                        value: wavelengthValue
                        onMoved: setParameter("wavelength", value)
                        Binding { target: wavelengthSlider; property: "value"; value: wavelengthValue; when: !wavelengthSlider.pressed }
                    }

                    Text { text: "Vitesse  " + speedValue.toFixed(2); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: speedSlider
                        Layout.fillWidth: true
                        from: 0.1; to: 5; stepSize: 0.01
                        value: speedValue
                        onMoved: setParameter("speed", value)
                        Binding { target: speedSlider; property: "value"; value: speedValue; when: !speedSlider.pressed }
                    }

                    Item { Layout.fillHeight: true }

                    Button {
                        Layout.fillWidth: true
                        text: addSourceMode ? "Cliquez sur la nappe…" : "Ajouter une source"
                        enabled: simulation && typeof simulation.addSource === "function"
                        onClicked: addSourceMode = !addSourceMode
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "Effacer les sources"
                        enabled: simulation && typeof simulation.clearSources === "function"
                        onClicked: { addSourceMode = false; simulation.clearSources() }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: addSourceMode
                              ? "Cliquez dans la surface pour placer une source."
                              : "Les sources et l’interférence restent calculées par le backend."
                        color: addSourceMode ? "#00ffaa" : "#9aa4c0"
                        font.pixelSize: 10
                        wrapMode: Text.WordWrap
                    }
                }
            }

            Rectangle {
                id: viewportPanel
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 15
                color: "#0f1728"
                border.color: "#2c3550"
                border.width: 2

                View3D {
                    id: interference3dScene
                    objectName: "interference3dScene"
                    anchors.fill: parent
                    renderMode: View3D.Offscreen
                    camera: interferenceCamera

                    environment: SceneEnvironment {
                        backgroundMode: SceneEnvironment.Color
                        clearColor: "#0f1728"
                    }

                    Node {
                        id: interferenceWorld

                        Node {
                            id: cameraOrigin

                            PerspectiveCamera {
                                id: interferenceCamera
                                position: Qt.vector3d(0,
                                                      interference3dView.cameraDistance * 0.62,
                                                      interference3dView.cameraDistance)
                                eulerRotation.x: -25
                                clipNear: 0.01
                                clipFar: 240
                            }
                        }

                        DirectionalLight {
                            eulerRotation: Qt.vector3d(-45, -30, 0)
                            brightness: 1.4
                        }

                        PointLight {
                            position: Qt.vector3d(2, 4, 5)
                            color: "#9fc7ff"
                            brightness: 70
                            quadraticFade: 1
                        }

                        Model {
                            source: "#Rectangle"
                            eulerRotation.x: -90
                            scale: Qt.vector3d(
                                interference3dView.fieldWidthWorld / 100.0,
                                interference3dView.fieldHeightWorld / 100.0,
                                1
                            )
                            materials: PrincipledMaterial {
                                baseColor: "#ffffff"
                                baseColorMap: Texture { sourceItem: fieldCanvas }
                                roughness: 0.8
                                metalness: 0.05
                            }
                        }
                    }

                    OrbitCameraController {
                        anchors.fill: parent
                        origin: cameraOrigin
                        camera: interferenceCamera
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    enabled: interference3dView.addSourceMode
                    z: 3
                    onClicked: {
                        if (!simulation || typeof simulation.addSource !== "function")
                            return
                        var x = Math.round(interference3dView.clamp(mouse.x / width, 0, 1)
                                           * Math.max(0, interference3dView.gridColumns - 1))
                        var y = Math.round(interference3dView.clamp(mouse.y / height, 0, 1)
                                           * Math.max(0, interference3dView.gridRows - 1))
                        simulation.addSource(x, y)
                        interference3dView.addSourceMode = false
                    }
                }

                Text {
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.margins: 14
                    text: interference3dView.addSourceMode ? "CLICK TO ADD SOURCE" : ""
                    color: "#00ffaa"
                    font.pixelSize: 14
                    font.bold: true
                }
            }
        }
    }

    Canvas {
        id: fieldCanvas
        width: 300
        height: 180
        x: -width - 20
        y: -height - 20
        antialiasing: false

        onPaint: {
            var context = getContext("2d")
            context.clearRect(0, 0, width, height)
            var columns = Math.max(1, interference3dView.gridColumns)
            var rows = Math.max(1, interference3dView.gridRows)
            var cellWidth = width / columns
            var cellHeight = height / rows
            for (var row = 0; row < rows; ++row) {
                for (var column = 0; column < columns; ++column) {
                    var index = row * columns + column
                    context.fillStyle = interference3dView.interferenceColor(
                        interference3dView.fieldValue(index))
                    context.fillRect(column * cellWidth, row * cellHeight,
                                     cellWidth + 0.5, cellHeight + 0.5)
                }
            }
        }
    }

    Connections {
        target: interference3dView.simulation
        ignoreUnknownSignals: true
        function onDataChanged() { interference3dView.requestFieldPaint() }
        function onWavelengthChanged() { interference3dView.parameterRevision++ }
        function onSpeedChanged() { interference3dView.parameterRevision++ }
    }
}
