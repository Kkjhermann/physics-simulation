import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

pragma ComponentBehavior: Bound

Rectangle {
    id: root
    objectName: "wave1d3DView"
    color: "transparent"
    clip: true

    // The application injects this backend as a QML context property.
    // qmllint disable unqualified
    property var simulation: (typeof waveSimulation !== "undefined") ? waveSimulation : null
    // qmllint enable unqualified
    property bool addSourceMode: false
    property int sourceRevision: 0
    property real amplitudeValue: simulation ? Number(simulation.amplitude) : 6
    property real frequencyValue: simulation ? Number(simulation.frequency) : 0.12
    property real dampingValue: simulation ? Number(simulation.damping) : 0.985
    property int gridColumns: simulation ? Math.max(1, Number(simulation.width)) : 120
    property int gridRows: simulation ? Math.max(1, Number(simulation.height)) : 80
    property int sourceCountValue: {
        sourceRevision
        return simulation && typeof simulation.sourceCount === "function"
                ? Math.max(0, Number(simulation.sourceCount())) : 0
    }
    property real cellWorldSize: 0.055
    property real fieldWidthWorld: Math.max(1, gridColumns * cellWorldSize)
    property real fieldHeightWorld: Math.max(1, gridRows * cellWorldSize)
    property real cameraDistance: Math.max(7, Math.max(fieldWidthWorld, fieldHeightWorld) * 1.55)

    function setParameter(name, value) {
        if (simulation)
            simulation[name] = Number(value)
    }

    function fieldValue(index) {
        if (!simulation || typeof simulation.get !== "function")
            return 0
        var value = Number(simulation.get(index))
        return isFinite(value) ? value : 0
    }

    function sourceCoordinate(index, axis) {
        if (!simulation)
            return 0
        var getter = axis === "x" ? "sourceX" : "sourceY"
        return typeof simulation[getter] === "function" ? Number(simulation[getter](index)) : 0
    }

    function requestFieldPaint() { fieldCanvas.requestPaint() }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 10

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 12

            Rectangle {
                Layout.preferredWidth: root.width < 700 ? 218 : 260
                Layout.fillHeight: true
                radius: 15
                color: "#1b1f2a"
                border.color: "#30394a"
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: root.width < 700 ? 12 : 16
                    spacing: 10

                    Text {
                        text: "ONDE 1D · ESPACE 3D"
                        color: "#ffb45c"
                        font.family: "Bahnschrift"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.5
                    }
                    Text {
                        text: "Propagation"
                        color: "#f1f4f8"
                        font.family: "Bahnschrift"
                        font.pixelSize: 22
                        font.bold: true
                    }
                    Text {
                        Layout.fillWidth: true
                        text: "Le champ reste calculé par la simulation. Faites glisser pour explorer la nappe."
                        color: "#8994a6"
                        font.family: "Segoe UI"
                        font.pixelSize: 11
                        wrapMode: Text.WordWrap
                    }

                    Button {
                        Layout.fillWidth: true
                        text: "▶  Démarrer"
                        enabled: root.simulation && !root.simulation.running
                        onClicked: if (root.simulation) root.simulation.start()
                    }
                    Button {
                        Layout.fillWidth: true
                        text: "■  Arrêter"
                        enabled: root.simulation && root.simulation.running
                        onClicked: if (root.simulation) root.simulation.stop()
                    }
                    Button {
                        Layout.fillWidth: true
                        text: "Réinitialiser le champ"
                        enabled: Boolean(root.simulation)
                        onClicked: if (root.simulation) root.simulation.reset()
                    }

                    Rectangle { Layout.fillWidth: true; Layout.preferredHeight: 1; color: "#30394a" }
                    Text { text: "PARAMÈTRES"; color: "#8994a6"; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1 }

                    Text { text: "Amplitude  " + root.amplitudeValue.toFixed(2); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: amplitudeSlider
                        Layout.fillWidth: true
                        from: 0.5; to: 8
                        value: root.amplitudeValue
                        onMoved: root.setParameter("amplitude", value)
                        Binding { target: amplitudeSlider; property: "value"; value: root.amplitudeValue; when: !amplitudeSlider.pressed }
                    }
                    Text { text: "Fréquence  " + root.frequencyValue.toFixed(2); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: frequencySlider
                        Layout.fillWidth: true
                        from: 0.05; to: 0.5
                        value: root.frequencyValue
                        onMoved: root.setParameter("frequency", value)
                        Binding { target: frequencySlider; property: "value"; value: root.frequencyValue; when: !frequencySlider.pressed }
                    }
                    Text { text: "Amortissement  " + root.dampingValue.toFixed(3); color: "#f1f4f8"; font.pixelSize: 12 }
                    Slider {
                        id: dampingSlider
                        Layout.fillWidth: true
                        from: 0.95; to: 1
                        value: root.dampingValue
                        onMoved: root.setParameter("damping", value)
                        Binding { target: dampingSlider; property: "value"; value: root.dampingValue; when: !dampingSlider.pressed }
                    }

                    Item { Layout.fillHeight: true; Layout.minimumHeight: 4 }
                    Button {
                        Layout.fillWidth: true
                        text: root.addSourceMode ? "Cliquez sur le champ…" : "+ Ajouter une source"
                        enabled: root.simulation && typeof root.simulation.addSource === "function"
                        onClicked: root.addSourceMode = !root.addSourceMode
                    }
                    Button {
                        Layout.fillWidth: true
                        text: "Effacer les sources"
                        enabled: root.simulation && typeof root.simulation.clearSources === "function"
                        onClicked: { root.addSourceMode = false; root.simulation.clearSources() }
                    }
                    Text {
                        text: root.sourceCountValue + (root.sourceCountValue === 1 ? " source" : " sources")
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

                Rectangle {
                    anchors.fill: parent
                    anchors.margins: 7
                    radius: 11
                    color: "transparent"
                    border.color: "#8ab4ff"
                    opacity: 0.14
                }

                View3D {
                    id: scene
                    anchors.fill: parent
                    anchors.margins: 4
                    renderMode: View3D.Offscreen
                    camera: camera
                    environment: SceneEnvironment {
                        backgroundMode: SceneEnvironment.Color
                        clearColor: "#0f1728"
                    }

                    Node {
                        Node {
                            id: cameraOrigin
                            PerspectiveCamera {
                                id: camera
                                position: Qt.vector3d(0, root.cameraDistance * 0.62, root.cameraDistance)
                                eulerRotation.x: -25
                                clipNear: 0.01
                                clipFar: 200
                            }
                        }
                        DirectionalLight { eulerRotation: Qt.vector3d(-45, -30, 0); brightness: 1.4 }
                        PointLight {
                            position: Qt.vector3d(2, 4, 5)
                            color: "#9fc7ff"
                            brightness: 70
                            quadraticFade: 1
                        }
                        Model {
                            source: "#Rectangle"
                            eulerRotation.x: -90
                            scale: Qt.vector3d(root.fieldWidthWorld / 100, root.fieldHeightWorld / 100, 1)
                            materials: PrincipledMaterial {
                                baseColor: "#ffffff"
                                baseColorMap: Texture { sourceItem: fieldCanvas }
                                roughness: 0.78
                                metalness: 0.05
                            }
                        }
                        Repeater3D {
                            model: root.sourceCountValue
                            delegate: Model {
                                required property int index
                                source: "#Sphere"
                                position: Qt.vector3d(
                                    (root.sourceCoordinate(index, "x") / Math.max(1, root.gridColumns - 1) - 0.5) * root.fieldWidthWorld,
                                    0.08,
                                    (root.sourceCoordinate(index, "y") / Math.max(1, root.gridRows - 1) - 0.5) * root.fieldHeightWorld)
                                scale: Qt.vector3d(0.0035, 0.0035, 0.0035)
                                materials: PrincipledMaterial { baseColor: "#ffb45c"; roughness: 0.25; metalness: 0.1 }
                            }
                        }
                    }

                    OrbitCameraController {
                        anchors.fill: parent
                        origin: cameraOrigin
                        camera: camera
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    z: 2
                    enabled: root.addSourceMode
                    cursorShape: enabled ? Qt.CrossCursor : Qt.ArrowCursor
                    onClicked: {
                        if (!root.simulation || typeof root.simulation.addSource !== "function")
                            return
                        var x = Math.round(Math.max(0, Math.min(1, mouse.x / width)) * (root.gridColumns - 1))
                        var y = Math.round(Math.max(0, Math.min(1, mouse.y / height)) * (root.gridRows - 1))
                        root.simulation.addSource(x, y)
                        root.addSourceMode = false
                    }
                }

                Text {
                    anchors.top: parent.top
                    anchors.right: parent.right
                    anchors.margins: 16
                    z: 3
                    text: root.addSourceMode ? "CLIQUEZ POUR AJOUTER UNE SOURCE" : "GLISSER POUR ORBITER  ·  MOLETTE POUR ZOOMER"
                    color: root.addSourceMode ? "#00ffaa" : "#8994a6"
                    font.family: "Bahnschrift"
                    font.pixelSize: 10
                    font.bold: true
                    font.letterSpacing: 0.8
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
            var columns = root.gridColumns
            var rows = root.gridRows
            var cellWidth = width / columns
            var cellHeight = height / rows
            for (var row = 0; row < rows; ++row) {
                for (var column = 0; column < columns; ++column) {
                    var value = root.fieldValue(row * columns + column)
                    var blue = Math.max(0, Math.min(1, 0.65 + value * 0.09))
                    var green = Math.max(0, Math.min(1, 0.25 + value * 0.05))
                    context.fillStyle = Qt.rgba(0.05, green, blue, 1)
                    context.fillRect(column * cellWidth, row * cellHeight, cellWidth + 0.6, cellHeight + 0.6)
                }
            }
            context.fillStyle = "rgba(140,190,255,0.16)"
            context.fillRect(0, 0, width, 2)
            context.fillRect(0, height - 2, width, 2)
            context.fillRect(0, 0, 2, height)
            context.fillRect(width - 2, 0, 2, height)
        }
    }

    Connections {
        target: root.simulation
        ignoreUnknownSignals: true
        function onDataChanged() { root.requestFieldPaint() }
        function onAmplitudeChanged() { root.requestFieldPaint() }
        function onSourcesChanged() { root.sourceRevision++; root.requestFieldPaint() }
    }
}
