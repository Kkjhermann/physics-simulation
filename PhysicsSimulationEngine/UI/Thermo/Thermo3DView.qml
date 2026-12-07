import QtQuick 2.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: thermo3dView
    objectName: "thermo3dView"
    // Match the 2D canvas surroundings: the room itself remains the darker
    // heatmap surface, while the space around it sits on the scene-panel tone.
    color: "#1b1f2a"
    clip: true

    // These properties are display-only adapters. The simulation remains the
    // single source of truth and is never advanced by this renderer.
    property var simulation: (typeof thermoSimulation !== "undefined") ? thermoSimulation : null
    property real roomWidthM: simulation ? finiteOr(simulation.roomWidth, 6) : 6
    property real roomDepthM: simulation ? finiteOr(simulation.roomDepth, 4) : 4
    property real initialTemperatureC: simulation ? finiteOr(simulation.initialTemperature, 20) : 20
    property real sourceTemperatureC: simulation ? finiteOr(simulation.sourceTemperature, 45) : 45
    property real sourceXM: simulation ? finiteOr(simulation.sourceX, 0.25) : 0.25
    property real sourceYM: simulation ? finiteOr(simulation.sourceY, 0.5) : 0.5
    property real sourceRadiusM: simulation ? finiteOr(simulation.sourceRadius, 0.35) : 0.35
    property bool sourceEnabled: simulation ? Boolean(simulation.sourceEnabled) : true
    property var temperatureField: simulation ? simulation.temperatures : []
    property int gridColumns: simulation ? Number(simulation.gridColumns) : 48
    property int gridRows: simulation ? Number(simulation.gridRows) : 32
    property real minimumTemperatureC: simulation ? finiteOr(simulation.minTemperature, initialTemperatureC) : initialTemperatureC
    property real maximumTemperatureC: simulation ? finiteOr(simulation.maxTemperature, initialTemperatureC) : initialTemperatureC
    property real averageTemperatureC: simulation ? finiteOr(simulation.averageTemperature, initialTemperatureC) : initialTemperatureC
    property var setSourcePosition: null

    property bool probeVisible: false
    property real probeTemperatureC: initialTemperatureC
    property real probeXM: 0
    property real probeYM: 0

    property color ink: "#f1f4f8"
    property color muted: "#8994a6"
    property color panelRaised: "#232938"
    property color line: "#30394a"
    property color orange: "#ffb45c"
    property color cyan: "#62d8dc"

    // The slab keeps the room aspect ratio while leaving enough space for
    // orbiting. Its z thickness is visual only; no third simulation axis is
    // introduced.
    property real sceneWidth: 5.8 * roomWidthM / Math.max(roomWidthM, roomDepthM)
    property real sceneDepth: 5.8 * roomDepthM / Math.max(roomWidthM, roomDepthM)
    property real cameraDistance: Math.max(7.5, Math.max(sceneWidth, sceneDepth) * 1.65 + 2.6)
    property real frameThickness: 0.12
    property real sourceRadiusWorld: Math.max(0.09,
        sourceRadiusM / Math.max(0.01, Math.min(roomWidthM, roomDepthM)) * Math.min(sceneWidth, sceneDepth))

    function finiteOr(value, fallback) {
        var number = Number(value)
        return isFinite(number) ? number : fallback
    }

    function clamp(value, minimum, maximum) {
        return Math.max(minimum, Math.min(maximum, value))
    }

    function fieldAt(index) {
        var field = temperatureField || []
        if (index >= 0 && index < field.length && isFinite(Number(field[index])))
            return Number(field[index])
        return initialTemperatureC
    }

    function sourceLocalTemperature() {
        var column = clamp(Math.floor(sourceXM * gridColumns), 0, Math.max(0, gridColumns - 1))
        var row = clamp(Math.floor(sourceYM * gridRows), 0, Math.max(0, gridRows - 1))
        return fieldAt(row * gridColumns + column)
    }

    // Keep this palette and interpolation identical to ThermoMainView.qml:
    // fixed cold → neutral → warm stops, smoothly blended over -20…60 °C.
    function temperatureColor(value) {
        var temperature = clamp(finiteOr(value, 20), -20, 60)
        var stops = [
            { temperature: -20, color: "#24508e" },
            { temperature: -5, color: "#2e8db5" },
            { temperature: 5, color: "#62d8dc" },
            { temperature: 20, color: "#d8d7bd" },
            { temperature: 40, color: "#ffb45c" },
            { temperature: 60, color: "#c94b48" }
        ]

        for (var index = 0; index < stops.length - 1; ++index) {
            var left = stops[index]
            var right = stops[index + 1]
            if (temperature <= right.temperature) {
                var amount = (temperature - left.temperature) / (right.temperature - left.temperature)
                amount = amount * amount * (3 - 2 * amount)
                var leftColor = left.color
                var rightColor = right.color
                var red = Math.round(parseInt(leftColor.slice(1, 3), 16) +
                                     (parseInt(rightColor.slice(1, 3), 16) - parseInt(leftColor.slice(1, 3), 16)) * amount)
                var green = Math.round(parseInt(leftColor.slice(3, 5), 16) +
                                       (parseInt(rightColor.slice(3, 5), 16) - parseInt(leftColor.slice(3, 5), 16)) * amount)
                var blue = Math.round(parseInt(leftColor.slice(5, 7), 16) +
                                      (parseInt(rightColor.slice(5, 7), 16) - parseInt(leftColor.slice(5, 7), 16)) * amount)
                return "#" + ("0" + red.toString(16)).slice(-2)
                            + ("0" + green.toString(16)).slice(-2)
                            + ("0" + blue.toString(16)).slice(-2)
            }
        }
        return stops[stops.length - 1].color
    }

    function formatNumber(value, decimals) {
        var number = finiteOr(value, NaN)
        return isFinite(number) ? number.toFixed(decimals) : "—"
    }

    function formatTemperature(value) {
        return formatNumber(value, 1) + " °C"
    }

    function worldX(normalizedX) {
        return (clamp(normalizedX, 0, 1) - 0.5) * sceneWidth
    }

    function worldY(normalizedY) {
        return (0.5 - clamp(normalizedY, 0, 1)) * sceneDepth
    }

    function normalizedX(pixelX) {
        return clamp(pixelX / Math.max(1, fieldSurface.width), 0, 1)
    }

    function normalizedY(pixelY) {
        return clamp(pixelY / Math.max(1, fieldSurface.height), 0, 1)
    }

    function probeAtPoint(pixelX, pixelY) {
        var x = normalizedX(pixelX)
        var y = normalizedY(pixelY)
        var columns = Math.max(1, gridColumns)
        var rows = Math.max(1, gridRows)
        var column = clamp(Math.floor(x * columns), 0, columns - 1)
        var row = clamp(Math.floor(y * rows), 0, rows - 1)
        probeXM = x * roomWidthM
        probeYM = y * roomDepthM
        probeTemperatureC = fieldAt(row * columns + column)
        probeVisible = true
    }

    function sourcePositionFromPoint(pixelX, pixelY) {
        // The renderer is the only layer converting pointer coordinates back
        // to normalized simulation coordinates. The write remains explicit.
        if (typeof setSourcePosition === "function")
            setSourcePosition(normalizedX(pixelX), normalizedY(pixelY))
    }

    function requestPaint() {
        heatmapCanvas.requestPaint()
    }

    Canvas {
        id: heatmapCanvas
        // One texture pixel per backend cell: 48 x 32, not one QML Model per cell.
        width: Math.max(1, gridColumns)
        height: Math.max(1, gridRows)
        visible: false

        onPaint: {
            var context = getContext("2d")
            context.clearRect(0, 0, width, height)
            var columns = Math.max(1, thermo3dView.gridColumns)
            var rows = Math.max(1, thermo3dView.gridRows)
            for (var row = 0; row < rows; ++row) {
                for (var column = 0; column < columns; ++column) {
                    var index = row * columns + column
                    context.fillStyle = thermo3dView.temperatureColor(thermo3dView.fieldAt(index))
                    context.fillRect(column, row, 1, 1)
                }
            }
        }
    }

    View3D {
        id: thermo3dScene
        objectName: "thermo3dScene"
        anchors.fill: parent
        renderMode: View3D.Offscreen
        camera: thermoCamera

        environment: SceneEnvironment {
            backgroundMode: SceneEnvironment.Color
            clearColor: "#1b1f2a"
        }

        Node {
            id: thermoWorld

            Node {
                id: cameraOrigin

                // The camera is intentionally a child of cameraOrigin: the
                // helper rotates the origin and never touches the simulation.
                PerspectiveCamera {
                    id: thermoCamera
                    position: Qt.vector3d(0, 0.05, thermo3dView.cameraDistance)
                    clipNear: 0.01
                    clipFar: 100
                }
            }

            DirectionalLight {
                eulerRotation: Qt.vector3d(-35, -25, 0)
                brightness: 1.25
            }

            PointLight {
                position: Qt.vector3d(1.8, 2.4, 4.5)
                color: "#9fc7ff"
                brightness: 70
                quadraticFade: 1
            }

            // A shallow backing gives the thermal piece a real 3D silhouette.
            Model {
                source: "#Cube"
                position: Qt.vector3d(0, 0, -0.12)
                scale: Qt.vector3d(thermo3dView.sceneWidth / 100,
                                   thermo3dView.sceneDepth / 100, 0.0025)
                materials: PrincipledMaterial {
                    baseColor: "#202937"
                    roughness: 0.82
                    metalness: 0.08
                }
            }

            // A single textured rectangle represents the whole 48 x 32 field.
            Model {
                source: "#Rectangle"
                position: Qt.vector3d(0, 0, 0.04)
                scale: Qt.vector3d(thermo3dView.sceneWidth / 100,
                                   thermo3dView.sceneDepth / 100, 1)
                materials: PrincipledMaterial {
                    baseColorMap: Texture { sourceItem: heatmapCanvas }
                    roughness: 0.94
                    metalness: 0.0
                }
            }

            Model {
                source: "#Cube"
                position: Qt.vector3d(-thermo3dView.sceneWidth / 2, 0, 0.16)
                scale: Qt.vector3d(thermo3dView.frameThickness / 100,
                                   (thermo3dView.sceneDepth + thermo3dView.frameThickness * 2) / 100,
                                   0.012)
                materials: PrincipledMaterial { baseColor: "#e0e6ee"; roughness: 0.52; metalness: 0.18 }
            }
            Model {
                source: "#Cube"
                position: Qt.vector3d(thermo3dView.sceneWidth / 2, 0, 0.16)
                scale: Qt.vector3d(thermo3dView.frameThickness / 100,
                                   (thermo3dView.sceneDepth + thermo3dView.frameThickness * 2) / 100,
                                   0.012)
                materials: PrincipledMaterial { baseColor: "#e0e6ee"; roughness: 0.52; metalness: 0.18 }
            }
            Model {
                source: "#Cube"
                position: Qt.vector3d(0, -thermo3dView.sceneDepth / 2, 0.16)
                scale: Qt.vector3d((thermo3dView.sceneWidth + thermo3dView.frameThickness * 2) / 100,
                                   thermo3dView.frameThickness / 100, 0.012)
                materials: PrincipledMaterial { baseColor: "#e0e6ee"; roughness: 0.52; metalness: 0.18 }
            }
            Model {
                source: "#Cube"
                position: Qt.vector3d(0, thermo3dView.sceneDepth / 2, 0.16)
                scale: Qt.vector3d((thermo3dView.sceneWidth + thermo3dView.frameThickness * 2) / 100,
                                   thermo3dView.frameThickness / 100, 0.012)
                materials: PrincipledMaterial { baseColor: "#e0e6ee"; roughness: 0.52; metalness: 0.18 }
            }

            Model {
                source: "#Cylinder"
                visible: thermo3dView.sourceEnabled
                position: Qt.vector3d(thermo3dView.worldX(thermo3dView.sourceXM),
                                      thermo3dView.worldY(thermo3dView.sourceYM), 0.18)
                eulerRotation.x: 90
                scale: Qt.vector3d(thermo3dView.sourceRadiusWorld / 50,
                                   0.0025, thermo3dView.sourceRadiusWorld / 50)
                materials: PrincipledMaterial {
                    baseColor: thermo3dView.sourceTemperatureC >= thermo3dView.sourceLocalTemperature() ? "#ffbd61" : "#65dce3"
                    opacity: 0.34
                    roughness: 0.35
                }
            }

            Model {
                source: "#Sphere"
                visible: thermo3dView.sourceEnabled
                position: Qt.vector3d(thermo3dView.worldX(thermo3dView.sourceXM),
                                      thermo3dView.worldY(thermo3dView.sourceYM), 0.3)
                scale: Qt.vector3d(thermo3dView.sourceRadiusWorld / 50,
                                   thermo3dView.sourceRadiusWorld / 50,
                                   thermo3dView.sourceRadiusWorld / 50)
                materials: PrincipledMaterial {
                    baseColor: thermo3dView.sourceTemperatureC >= thermo3dView.sourceLocalTemperature() ? "#ffbd61" : "#65dce3"
                    emissiveFactor: Qt.vector3d(0.2, 0.1, 0.02)
                    roughness: 0.24
                    metalness: 0.12
                }
            }
        }

        OrbitCameraController {
            anchors.fill: parent
            origin: cameraOrigin
            camera: thermoCamera
        }
    }

    // This 2D interaction surface is deliberately separate from the 3D
    // geometry. Its normalized x/y mapping stays stable as the camera orbits.
    Item {
        id: fieldSurface
        z: 2
        anchors.centerIn: parent
        property real aspect: thermo3dView.sceneWidth / Math.max(0.01, thermo3dView.sceneDepth)
        width: Math.min(parent.width - 42, (parent.height - 42) * aspect)
        height: width / Math.max(0.01, aspect)

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            // A drag may be taken over by OrbitCameraController; a click is
            // still handled here for the source and probe interactions.
            preventStealing: false
            onPositionChanged: function(mouse) { thermo3dView.probeAtPoint(mouse.x, mouse.y) }
            onEntered: thermo3dView.probeAtPoint(mouseX, mouseY)
            onExited: thermo3dView.probeVisible = false
            onClicked: thermo3dView.sourcePositionFromPoint(mouse.x, mouse.y)
        }
    }

    Rectangle {
        id: sourceMarker
        objectName: "sourceHitArea3D"
        property bool dragging: false
        z: 5
        width: 30
        height: 30
        radius: 15
        visible: thermo3dView.sourceEnabled
        color: thermo3dView.sourceTemperatureC >= thermo3dView.sourceLocalTemperature() ? "#ffbd61" : "#65dce3"
        border.color: "#ffffff"
        border.width: 2
        Binding { target: sourceMarker; property: "x"; value: fieldSurface.x + thermo3dView.sourceXM * fieldSurface.width - sourceMarker.width / 2; when: !sourceMarker.dragging }
        Binding { target: sourceMarker; property: "y"; value: fieldSurface.y + thermo3dView.sourceYM * fieldSurface.height - sourceMarker.height / 2; when: !sourceMarker.dragging }
        Text {
            anchors.centerIn: parent
            text: thermo3dView.sourceTemperatureC >= thermo3dView.sourceLocalTemperature() ? "＋" : "−"
            color: "#17202a"
            font.pixelSize: 18
            font.bold: true
        }

        MouseArea {
            anchors.fill: parent
            objectName: "sourceMarkerDragArea3D"
            cursorShape: Qt.OpenHandCursor
            onPressed: { sourceMarker.dragging = true; cursorShape = Qt.ClosedHandCursor }
            onPositionChanged: {
                if (pressed) {
                    var nextX = thermo3dView.clamp((sourceMarker.x - fieldSurface.x + mouse.x) / fieldSurface.width, 0, 1)
                    var nextY = thermo3dView.clamp((sourceMarker.y - fieldSurface.y + mouse.y) / fieldSurface.height, 0, 1)
                    if (typeof thermo3dView.setSourcePosition === "function")
                        thermo3dView.setSourcePosition(nextX, nextY)
                    sourceMarker.x = fieldSurface.x + nextX * fieldSurface.width - sourceMarker.width / 2
                    sourceMarker.y = fieldSurface.y + nextY * fieldSurface.height - sourceMarker.height / 2
                }
            }
            onReleased: { sourceMarker.dragging = false; cursorShape = Qt.OpenHandCursor }
            onCanceled: sourceMarker.dragging = false
        }
    }

    Rectangle {
        visible: thermo3dView.probeVisible
        z: 6
        x: thermo3dView.clamp(fieldSurface.x + thermo3dView.probeXM / Math.max(0.01, thermo3dView.roomWidthM) * fieldSurface.width + 12,
                              6, parent.width - width - 6)
        y: thermo3dView.clamp(fieldSurface.y + thermo3dView.probeYM / Math.max(0.01, thermo3dView.roomDepthM) * fieldSurface.height - height - 8,
                              6, parent.height - height - 6)
        width: 142
        height: 52
        radius: 10
        color: "#151b24e8"
        border.color: thermo3dView.line
        Column {
            anchors.fill: parent
            anchors.margins: 9
            spacing: 2
            Text { text: thermo3dView.formatTemperature(thermo3dView.probeTemperatureC); color: thermo3dView.ink; font.pixelSize: 14; font.bold: true }
            Text { text: thermo3dView.formatNumber(thermo3dView.probeXM, 1) + " m · " + thermo3dView.formatNumber(thermo3dView.probeYM, 1) + " m"; color: thermo3dView.muted; font.pixelSize: 10 }
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: 12
        width: 272
        height: 42
        radius: 12
        color: thermo3dView.panelRaised
        border.color: thermo3dView.line

        Text {
            anchors.fill: parent
            anchors.leftMargin: 13
            anchors.rightMargin: 13
            text: "3D  •  glisser pour orbiter  /  molette pour zoomer"
            color: thermo3dView.ink
            font.pixelSize: 12
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    Rectangle {
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 12
        width: 184
        height: 42
        radius: 12
        color: thermo3dView.panelRaised
        border.color: thermo3dView.line

        Text {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            text: thermo3dView.gridColumns + " × " + thermo3dView.gridRows
                  + "  ·  " + thermo3dView.formatTemperature(thermo3dView.minimumTemperatureC)
                  + " — " + thermo3dView.formatTemperature(thermo3dView.maximumTemperatureC)
            color: thermo3dView.muted
            font.pixelSize: 10
            horizontalAlignment: Text.AlignRight
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    Connections {
        target: thermo3dView.simulation
        ignoreUnknownSignals: true
        function onFieldChanged() { thermo3dView.requestPaint() }
        function onParametersChanged() { thermo3dView.requestPaint() }
    }

    onTemperatureFieldChanged: requestPaint()
    onGridColumnsChanged: requestPaint()
    onGridRowsChanged: requestPaint()
}
