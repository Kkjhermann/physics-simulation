import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: surface3dView
    objectName: "surface3dView"

    color: "transparent"
    clip: true

    property var simulation: (typeof waveSimulation !== "undefined") ? waveSimulation : null
    property bool addSourceMode: false
    property int parameterRevision: 0
    property int sourceRevision: 0
    property real amplitudeValue: simulation ? Number(simulation.amplitude) : 6
    property real frequencyValue: simulation ? Number(simulation.frequency) : 0.12
    property real dampingValue: simulation ? Number(simulation.damping) : 0.985
    property int gridColumns: simulation ? Math.max(1, Number(simulation.width)) : 120
    property int gridRows: simulation ? Math.max(1, Number(simulation.height)) : 80
    property int sourceCountValue: {
        sourceRevision
        if (!simulation || typeof simulation.sourceCount !== "function")
            return 0
        return Math.max(0, Number(simulation.sourceCount()))
    }
    property real cellWorldSize: 0.04
    property real fieldWidthWorld: Math.max(1, gridColumns * cellWorldSize)
    property real fieldHeightWorld: Math.max(1, gridRows * cellWorldSize)
    property real cameraDistance: Math.max(6.5,
                                           Math.max(fieldWidthWorld, fieldHeightWorld) * 1.7 + 2.5)

    function clamp(value, minimum, maximum) {
        return Math.max(minimum, Math.min(maximum, value))
    }

    function setParameter(name, value) {
        if (simulation && typeof simulation[name] !== "undefined")
            simulation[name] = Number(value)
    }

    function sourceCoordinate(index, axis) {
        if (!simulation)
            return 0
        var methodName = axis === "x" ? "sourceX" : "sourceY"
        if (typeof simulation[methodName] !== "function")
            return 0
        var limit = axis === "x" ? gridColumns - 1 : gridRows - 1
        return clamp(Number(simulation[methodName](index)), 0, Math.max(0, limit))
    }

    function sourceWorldPosition(index) {
        return Qt.vector3d(
            (sourceCoordinate(index, "x") / Math.max(1, gridColumns - 1) - 0.5)
                * fieldWidthWorld,
            0.08,
            (sourceCoordinate(index, "y") / Math.max(1, gridRows - 1) - 0.5)
                * fieldHeightWorld
        )
    }

    function moveSourceFromOverlay(index, pixelX, pixelY) {
        if (!simulation || typeof simulation.moveSource !== "function")
            return
        var x = Math.round(clamp(pixelX / sourceOverlay.width, 0, 1)
                           * Math.max(0, gridColumns - 1))
        var y = Math.round(clamp(pixelY / sourceOverlay.height, 0, 1)
                           * Math.max(0, gridRows - 1))
        simulation.moveSource(index, x, y)
    }

    function fieldValue(index) {
        if (!simulation || typeof simulation.get !== "function")
            return 0
        var value = Number(simulation.get(index))
        return isFinite(value) ? value : 0
    }

    function amplitudeColor(value) {
        var normalized = clamp(Number(value) / Math.max(1.5, Math.abs(amplitudeValue) * 0.85), -1, 1)
        if (normalized < 0) {
            var trough = normalized + 1
            return Qt.rgba(0.05 + 0.20 * trough,
                           0.18 + 0.66 * trough,
                           0.52 + 0.34 * trough, 1)
        }
        if (normalized < 0.28) {
            var mid = normalized / 0.28
            return Qt.rgba(0.25 + 0.75 * mid,
                           0.84 - 0.23 * mid,
                           0.86 - 0.60 * mid, 1)
        }
        var crest = (normalized - 0.28) / 0.72
        return Qt.rgba(1.0 - 0.04 * crest,
                       0.61 - 0.33 * crest,
                       0.26 + 0.20 * crest, 1)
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
                color: "#1b1f2a"
                border.color: "#30394a"
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 14
                    spacing: 8

                    Text {
                        text: "SURFACE 3D"
                        color: "#ffb45c"
                        font.family: "Bahnschrift"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.6
                    }

                    Text {
                        text: "Bassin d’ondes"
                        color: "#f1f4f8"
                        font.family: "Bahnschrift"
                        font.pixelSize: 21
                        font.bold: true
                    }

                    Button {
                        id: surfaceStartButton
                        Layout.fillWidth: true
                        text: "Démarrer"
                        enabled: simulation && !simulation.running
                        onClicked: if (simulation) simulation.start()
                    }

                    Button {
                        id: surfacePauseButton
                        Layout.fillWidth: true
                        text: "Pause"
                        enabled: simulation && simulation.running
                        onClicked: if (simulation) simulation.stop()
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "Réinitialiser"
                        enabled: Boolean(simulation)
                        onClicked: if (simulation) simulation.reset()
                    }

                    Rectangle { Layout.fillWidth: true; height: 1; color: "#30394a" }

                    Text { text: "PARAMÈTRES DE L’ONDE"; color: "#8994a6"; font.pixelSize: 10; font.bold: true }

                    Text { text: "Amplitude  " + amplitudeValue.toFixed(2); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: amplitudeSlider
                        Layout.fillWidth: true
                        from: 0; to: 12; stepSize: 0.1
                        value: amplitudeValue
                        onMoved: setParameter("amplitude", value)
                        Binding { target: amplitudeSlider; property: "value"; value: amplitudeValue; when: !amplitudeSlider.pressed }
                    }

                    Text { text: "Fréquence  " + frequencyValue.toFixed(2); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: frequencySlider
                        Layout.fillWidth: true
                        from: 0.01; to: 1; stepSize: 0.01
                        value: frequencyValue
                        onMoved: setParameter("frequency", value)
                        Binding { target: frequencySlider; property: "value"; value: frequencyValue; when: !frequencySlider.pressed }
                    }

                    Text { text: "Amortissement  " + dampingValue.toFixed(3); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: dampingSlider
                        Layout.fillWidth: true
                        from: 0.8; to: 1; stepSize: 0.001
                        value: dampingValue
                        onMoved: setParameter("damping", value)
                        Binding { target: dampingSlider; property: "value"; value: dampingValue; when: !dampingSlider.pressed }
                    }

                    Item { Layout.fillHeight: true }

                    Button {
                        Layout.fillWidth: true
                        text: addSourceMode ? "Cliquez sur la nappe…" : "+ Ajouter une source"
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
                        text: sourceCountValue + (sourceCountValue === 1 ? " source" : " sources")
                        color: "#8994a6"
                        font.pixelSize: 11
                    }
                }
            }

            Rectangle {
                id: viewportPanel
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 15
                color: "#0f1728"
                border.color: "#3a4a6a"
                border.width: 2

                View3D {
                    id: surface3dScene
                    objectName: "surface3dScene"
                    anchors.fill: parent
                    renderMode: View3D.Offscreen
                    camera: surfaceCamera

                    environment: SceneEnvironment {
                        backgroundMode: SceneEnvironment.Color
                        clearColor: "#0f1728"
                    }

                    Node {
                        id: surfaceWorld

                        Node {
                            id: cameraOrigin

                            PerspectiveCamera {
                                id: surfaceCamera
                                position: Qt.vector3d(0,
                                                      surface3dView.cameraDistance * 0.62,
                                                      surface3dView.cameraDistance)
                                eulerRotation.x: -25
                                clipNear: 0.01
                                clipFar: 200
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
                                surface3dView.fieldWidthWorld / 100.0,
                                surface3dView.fieldHeightWorld / 100.0,
                                1
                            )
                            materials: PrincipledMaterial {
                                baseColor: "#ffffff"
                                baseColorMap: Texture { sourceItem: fieldCanvas }
                                roughness: 0.78
                                metalness: 0.05
                            }
                        }

                        Repeater3D {
                            model: surface3dView.sourceCountValue
                            delegate: Model {
                                required property int index
                                source: "#Sphere"
                                position: surface3dView.sourceWorldPosition(index)
                                scale: Qt.vector3d(0.0035, 0.0035, 0.0035)
                                materials: PrincipledMaterial {
                                    baseColor: "#ffb45c"
                                    roughness: 0.25
                                    metalness: 0.1
                                }
                            }
                        }
                    }

                    OrbitCameraController {
                        anchors.fill: parent
                        origin: cameraOrigin
                        camera: surfaceCamera
                    }
                }

                Item {
                    id: sourceOverlay
                    anchors.fill: parent
                    z: 3

                    MouseArea {
                        anchors.fill: parent
                        enabled: surface3dView.addSourceMode
                        onClicked: {
                            if (!simulation || typeof simulation.addSource !== "function")
                                return
                            var x = Math.round(surface3dView.clamp(mouse.x / width, 0, 1)
                                               * Math.max(0, surface3dView.gridColumns - 1))
                            var y = Math.round(surface3dView.clamp(mouse.y / height, 0, 1)
                                               * Math.max(0, surface3dView.gridRows - 1))
                            simulation.addSource(x, y)
                            surface3dView.addSourceMode = false
                        }
                    }

                    Repeater {
                        model: surface3dView.sourceCountValue
                        delegate: Rectangle {
                            required property int index
                            width: 18
                            height: 18
                            radius: 9
                            color: "#ffb45c"
                            border.color: "#ffffff"
                            border.width: 2
                            x: surface3dView.sourceCoordinate(index, "x")
                               / Math.max(1, surface3dView.gridColumns - 1) * sourceOverlay.width - width / 2
                            y: surface3dView.sourceCoordinate(index, "y")
                               / Math.max(1, surface3dView.gridRows - 1) * sourceOverlay.height - height / 2

                            MouseArea {
                                anchors.fill: parent
                                drag.target: parent
                                onPositionChanged: if (pressed)
                                    surface3dView.moveSourceFromOverlay(
                                        parent.index,
                                        parent.x + parent.width / 2,
                                        parent.y + parent.height / 2)
                            }
                        }
                    }

                    Text {
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.margins: 14
                        text: surface3dView.addSourceMode ? "CLIQUEZ POUR AJOUTER" : ""
                        color: "#00ffaa"
                        font.pixelSize: 14
                        font.bold: true
                    }
                }
            }
        }
    }

    Canvas {
        id: fieldCanvas
        width: 240
        height: 160
        x: -width - 20
        y: -height - 20
        antialiasing: false

        onPaint: {
            var context = getContext("2d")
            context.clearRect(0, 0, width, height)
            var columns = Math.max(1, surface3dView.gridColumns)
            var rows = Math.max(1, surface3dView.gridRows)
            var cellWidth = width / columns
            var cellHeight = height / rows
            for (var row = 0; row < rows; ++row) {
                for (var column = 0; column < columns; ++column) {
                    var index = row * columns + column
                    context.fillStyle = surface3dView.amplitudeColor(
                        surface3dView.fieldValue(index))
                    context.fillRect(column * cellWidth, row * cellHeight,
                                     cellWidth + 0.6, cellHeight + 0.6)
                }
            }
        }
    }

    Connections {
        target: surface3dView.simulation
        ignoreUnknownSignals: true
        function onDataChanged() { surface3dView.requestFieldPaint() }
        function onAmplitudeChanged() { surface3dView.parameterRevision++; surface3dView.requestFieldPaint() }
        function onFrequencyChanged() { surface3dView.parameterRevision++ }
        function onDampingChanged() { surface3dView.parameterRevision++ }
        function onSourcesChanged() { surface3dView.sourceRevision++; surface3dView.requestFieldPaint() }
    }
}
