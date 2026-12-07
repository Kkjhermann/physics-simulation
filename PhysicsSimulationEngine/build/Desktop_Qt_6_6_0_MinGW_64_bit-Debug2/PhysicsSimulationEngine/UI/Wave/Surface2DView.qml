pragma ComponentBehavior: Bound

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    objectName: "surface2dView"
    anchors.fill: parent
    color: "transparent"

    // waveSimulation is supplied by the application context at runtime.
    // qmllint disable unqualified
    property var simulation: (typeof waveSimulation !== "undefined") ? waveSimulation : null
    // qmllint enable unqualified
    property bool wide: width >= 960
    property bool compact: width < 720
    property int parameterRevision: 0
    property int sourceRevision: 0
    property int runningRevision: 0
    property color ink: "#f1f4f8"
    property color muted: "#8994a6"
    property color panel: "#1b1f2a"
    property color line: "#30394a"
    property color orange: "#ffb45c"
    property color cyan: "#62d8dc"
    property color positive: "#f56b74"

    property real amplitudeValue: { root.parameterRevision; return root.simulationNumber("amplitude", 6) }
    property real frequencyValue: { root.parameterRevision; return root.simulationNumber("frequency", 0.12) }
    property real dampingValue: { root.parameterRevision; return root.simulationNumber("damping", 0.985) }
    property int gridColumns: Math.max(1, Math.round(root.simulationNumber("width", 120)))
    property int gridRows: Math.max(1, Math.round(root.simulationNumber("height", 80)))
    property bool running: {
        root.runningRevision
        return root.simulation !== null && Boolean(root.simulation.running)
    }
    property bool addSourceMode: false
    property int sourceCountValue: { root.sourceRevision; return root.readSourceCount() }

    function simulationNumber(name, fallback) {
        if (!root.simulation)
            return fallback
        var value = Number(root.simulation[name])
        return isFinite(value) ? value : fallback
    }

    function clamp(value, minimum, maximum) {
        return Math.max(minimum, Math.min(maximum, value))
    }

    function setParameter(name, value) {
        if (!root.simulation || typeof root.simulation[name] === "undefined")
            return
        root.simulation[name] = Number(value)
    }

    function readSourceCount() {
        if (!root.simulation || typeof root.simulation.sourceCount !== "function")
            return 0
        var count = Number(root.simulation.sourceCount())
        return isFinite(count) ? Math.max(0, Math.floor(count)) : 0
    }

    function sourceCoordinate(index, axis) {
        if (!root.simulation)
            return 0
        var methodName = axis === "x" ? "sourceX" : "sourceY"
        if (typeof root.simulation[methodName] !== "function")
            return 0
        var coordinate = Number(root.simulation[methodName](index))
        var limit = axis === "x" ? root.gridColumns - 1 : root.gridRows - 1
        return isFinite(coordinate) ? root.clamp(coordinate, 0, Math.max(0, limit)) : 0
    }

    function sourcePixelX(index) {
        root.sourceRevision
        return surfaceCanvas.fieldLeft
                + sourceCoordinate(index, "x") / Math.max(1, root.gridColumns - 1) * surfaceCanvas.fieldWidth
    }

    function sourcePixelY(index) {
        root.sourceRevision
        return surfaceCanvas.fieldTop
                + sourceCoordinate(index, "y") / Math.max(1, root.gridRows - 1) * surfaceCanvas.fieldHeight
    }

    function pixelIsInField(pixelX, pixelY) {
        return pixelX >= surfaceCanvas.fieldLeft
                && pixelX <= surfaceCanvas.fieldLeft + surfaceCanvas.fieldWidth
                && pixelY >= surfaceCanvas.fieldTop
                && pixelY <= surfaceCanvas.fieldTop + surfaceCanvas.fieldHeight
    }

    function coordinateFromPixel(pixelX, pixelY) {
        return {
            x: Math.round(clamp((pixelX - surfaceCanvas.fieldLeft) / surfaceCanvas.fieldWidth, 0, 1)
                          * Math.max(0, root.gridColumns - 1)),
            y: Math.round(clamp((pixelY - surfaceCanvas.fieldTop) / surfaceCanvas.fieldHeight, 0, 1)
                          * Math.max(0, root.gridRows - 1))
        }
    }

    function moveSourceAt(index, pixelX, pixelY) {
        if (!root.simulation || typeof root.simulation.moveSource !== "function"
                || !root.pixelIsInField(pixelX, pixelY))
            return
        var coordinate = root.coordinateFromPixel(pixelX, pixelY)
        root.simulation.moveSource(index, coordinate.x, coordinate.y)
    }

    function fieldValue(index) {
        if (!root.simulation || typeof root.simulation.get !== "function")
            return 0
        var value = Number(root.simulation.get(index))
        return isFinite(value) ? value : 0
    }

    // Signed palette: blue for a trough, cyan at zero, orange/pink for a crest.
    function amplitudeColor(value) {
        var scale = Math.max(1.5, Math.abs(root.amplitudeValue) * 0.85)
        var normalized = root.clamp(Number(value) / scale, -1, 1)
        var startR
        var startG
        var startB
        var endR
        var endG
        var endB
        var blend

        if (normalized < 0) {
            startR = 0.05; startG = 0.18; startB = 0.52
            endR = 0.25; endG = 0.84; endB = 0.86
            blend = normalized + 1
        } else if (normalized < 0.28) {
            startR = 0.25; startG = 0.84; startB = 0.86
            endR = 1.0; endG = 0.61; endB = 0.26
            blend = normalized / 0.28
        } else {
            startR = 1.0; startG = 0.61; startB = 0.26
            endR = 0.96; endG = 0.28; endB = 0.46
            blend = (normalized - 0.28) / 0.72
        }
        return Qt.rgba(startR + (endR - startR) * blend,
                       startG + (endG - startG) * blend,
                       startB + (endB - startB) * blend, 1)
    }

    function format(value, decimals) {
        return Number(value).toFixed(decimals)
    }

    Component.onDestruction: {
        if (root.simulation && typeof root.simulation.stop === "function")
            root.simulation.stop()
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: root.compact ? 8 : 0
        spacing: 12

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: root.compact ? 70 : 76
            radius: 15
            color: root.panel
            border.color: root.line
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: root.compact ? 13 : 17
                spacing: 12

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 3
                    Text {
                        text: "SURFACE 2D"
                        color: root.orange
                        font.family: "Bahnschrift"
                        font.pixelSize: 10
                        font.bold: true
                        font.letterSpacing: 1.8
                    }
                    Text {
                        text: "Bassin d’ondes"
                        color: root.ink
                        font.family: "Bahnschrift"
                        font.pixelSize: root.compact ? 21 : 25
                        font.bold: true
                    }
                }

                Rectangle {
                    Layout.preferredWidth: root.compact ? 105 : 122
                    Layout.preferredHeight: 30
                    radius: 15
                    color: root.running ? "#17392f" : "#252b36"
                    border.color: root.running ? "#2eaa7b" : root.line
                    Row {
                        anchors.centerIn: parent
                        spacing: 7
                        Rectangle {
                            width: 7; height: 7; radius: 4
                            color: root.running ? "#67e1ad" : root.muted
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: root.running ? "EN COURS" : "EN PAUSE"
                            color: root.running ? "#8ce8bf" : root.muted
                            font.pixelSize: 10
                            font.bold: true
                        }
                    }
                }
            }
        }

        Flickable {
            id: pageScroll
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            contentWidth: width
            contentHeight: dashboard.implicitHeight + 4
            boundsBehavior: Flickable.StopAtBounds

            GridLayout {
                id: dashboard
                width: pageScroll.width
                columns: root.wide ? 2 : 1
                columnSpacing: 14
                rowSpacing: 14

                Rectangle {
                    id: controlsPanel
                    Layout.fillWidth: true
                    Layout.fillHeight: root.wide
                    Layout.preferredWidth: root.wide ? 292 : -1
                    Layout.maximumWidth: root.wide ? 320 : 10000
                    Layout.preferredHeight: root.wide ? 540 : 430
                    radius: 17
                    color: root.panel
                    border.color: root.line
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "RÉGLAGES"; color: root.orange; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1.6 }
                            Item { Layout.fillWidth: true }
                            Text { text: root.gridColumns + " × " + root.gridRows; color: root.muted; font.pixelSize: 11 }
                        }
                        Text { text: "Piloter la propagation"; color: root.ink; font.family: "Bahnschrift"; font.pixelSize: 19; font.bold: true }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 7
                            Button {
                                id: startButton
                                objectName: "startButton"
                                Layout.fillWidth: true; Layout.preferredHeight: 33
                                text: "Démarrer"
                                enabled: root.simulation !== null && !root.running
                                onClicked: if (root.simulation && typeof root.simulation.start === "function") root.simulation.start()
                                contentItem: Text { text: startButton.text; color: startButton.enabled ? "#10231e" : root.muted; font.pixelSize: 11; font.bold: true; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                background: Rectangle { radius: 9; color: startButton.enabled ? "#67e1ad" : "#2a323e" }
                            }
                            Button {
                                id: pauseButton
                                objectName: "pauseButton"
                                Layout.fillWidth: true; Layout.preferredHeight: 33
                                text: "Pause"
                                enabled: root.simulation !== null && root.running
                                onClicked: if (root.simulation && typeof root.simulation.stop === "function") root.simulation.stop()
                                contentItem: Text { text: pauseButton.text; color: pauseButton.enabled ? root.ink : root.muted; font.pixelSize: 11; font.bold: true; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                background: Rectangle { radius: 9; color: pauseButton.enabled ? "#394252" : "#2a323e" }
                            }
                        }

                        Button {
                            id: resetButton
                            objectName: "resetButton"
                            Layout.fillWidth: true; Layout.preferredHeight: 30
                            text: "Réinitialiser"
                            enabled: root.simulation !== null
                            onClicked: if (root.simulation && typeof root.simulation.reset === "function") root.simulation.reset()
                            contentItem: Text { text: resetButton.text; color: resetButton.enabled ? root.muted : "#596476"; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                            background: Rectangle { radius: 9; color: "transparent"; border.color: resetButton.enabled ? root.line : "#252c37" }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 1
                            color: root.line
                        }

                        Flickable {
                            id: controlsScroll
                            Layout.fillWidth: true; Layout.fillHeight: true
                            clip: true; contentWidth: width; contentHeight: controlContent.implicitHeight + 4
                            boundsBehavior: Flickable.StopAtBounds

                            ColumnLayout {
                                id: controlContent
                                width: controlsScroll.width
                                spacing: 8
                                Text { text: "PARAMÈTRES DE L’ONDE"; color: root.muted; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1.3 }

                                RowLayout {
                                    Layout.fillWidth: true
                                    Text {
                                        text: "Amplitude"
                                        color: root.muted
                                        font.pixelSize: 12
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text {
                                        text: root.format(root.amplitudeValue, 2)
                                        color: root.ink
                                        font.pixelSize: 12
                                        font.bold: true
                                    }
                                }
                                Slider {
                                    id: amplitudeSlider
                                    Layout.fillWidth: true; Layout.preferredHeight: 18; from: 0; to: 12; stepSize: 0.1; enabled: root.simulation !== null
                                    onMoved: root.setParameter("amplitude", value)
                                    background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                    contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: amplitudeSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.orange }
                                    handle: Rectangle { x: amplitudeSlider.visualPosition * (amplitudeSlider.width - width); y: amplitudeSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: root.orange; border.color: "#fff1d5" }
                                    Binding { target: amplitudeSlider; property: "value"; value: root.clamp(root.amplitudeValue, amplitudeSlider.from, amplitudeSlider.to); when: !amplitudeSlider.pressed }
                                }

                                RowLayout {
                                    Layout.fillWidth: true
                                    Text {
                                        text: "Fréquence"
                                        color: root.muted
                                        font.pixelSize: 12
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text {
                                        text: root.format(root.frequencyValue, 2)
                                        color: root.ink
                                        font.pixelSize: 12
                                        font.bold: true
                                    }
                                }
                                Slider {
                                    id: frequencySlider
                                    Layout.fillWidth: true; Layout.preferredHeight: 18; from: 0.01; to: 1; stepSize: 0.01; enabled: root.simulation !== null
                                    onMoved: root.setParameter("frequency", value)
                                    background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                    contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: frequencySlider.visualPosition * parent.width; height: 4; radius: 2; color: root.cyan }
                                    handle: Rectangle { x: frequencySlider.visualPosition * (frequencySlider.width - width); y: frequencySlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: root.cyan; border.color: "#e2ffff" }
                                    Binding { target: frequencySlider; property: "value"; value: root.clamp(root.frequencyValue, frequencySlider.from, frequencySlider.to); when: !frequencySlider.pressed }
                                }

                                RowLayout {
                                    Layout.fillWidth: true
                                    Text {
                                        text: "Amortissement"
                                        color: root.muted
                                        font.pixelSize: 12
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text {
                                        text: root.format(root.dampingValue, 3)
                                        color: root.ink
                                        font.pixelSize: 12
                                        font.bold: true
                                    }
                                }
                                Slider {
                                    id: dampingSlider
                                    Layout.fillWidth: true; Layout.preferredHeight: 18; from: 0.8; to: 1; stepSize: 0.001; enabled: root.simulation !== null
                                    onMoved: root.setParameter("damping", value)
                                    background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                    contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: dampingSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.positive }
                                    handle: Rectangle { x: dampingSlider.visualPosition * (dampingSlider.width - width); y: dampingSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: root.positive; border.color: "#ffd9de" }
                                    Binding { target: dampingSlider; property: "value"; value: root.clamp(root.dampingValue, dampingSlider.from, dampingSlider.to); when: !dampingSlider.pressed }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 1
                                    Layout.topMargin: 3
                                    color: root.line
                                }
                                Button {
                                    id: addSourceButton
                                    objectName: "addSourceButton"
                                    Layout.fillWidth: true; Layout.preferredHeight: 34
                                    text: root.addSourceMode ? "Cliquez dans le bassin…" : "+ Ajouter une source"
                                    enabled: root.simulation !== null && typeof root.simulation.addSource === "function"
                                    onClicked: root.addSourceMode = !root.addSourceMode
                                    contentItem: Text { text: addSourceButton.text; color: addSourceButton.enabled ? (root.addSourceMode ? "#10231e" : root.cyan) : root.muted; font.pixelSize: 11; font.bold: true; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                    background: Rectangle { radius: 9; color: root.addSourceMode ? root.cyan : "#1e343a"; border.color: root.addSourceMode ? "#bffcfb" : "#315464" }
                                }
                                Button {
                                    id: clearSourcesButton
                                    Layout.fillWidth: true; Layout.preferredHeight: 30
                                    text: "Effacer les sources"
                                    enabled: root.simulation !== null && typeof root.simulation.clearSources === "function"
                                    onClicked: { root.addSourceMode = false; root.simulation.clearSources() }
                                    contentItem: Text { text: clearSourcesButton.text; color: clearSourcesButton.enabled ? root.muted : "#596476"; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                    background: Rectangle { radius: 9; color: "transparent"; border.color: clearSourcesButton.enabled ? root.line : "#252c37" }
                                }
                                Text {
                                    Layout.fillWidth: true
                                    text: root.addSourceMode ? "Cliquez dans l’eau pour placer une source." : "Glissez un marqueur pour déplacer sa source."
                                    color: root.addSourceMode ? root.cyan : root.muted
                                    font.pixelSize: 10; wrapMode: Text.WordWrap
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: basinPanel
                    Layout.fillWidth: true
                    Layout.fillHeight: root.wide
                    Layout.minimumWidth: root.wide ? 500 : -1
                    Layout.preferredHeight: root.wide ? 540 : 480
                    radius: 17
                    color: root.panel
                    border.color: root.line
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 8
                        RowLayout {
                            Layout.fillWidth: true
                            Text { text: "CARTE D’AMPLITUDE"; color: root.orange; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1.5 }
                            Item { Layout.fillWidth: true }
                            Text { text: root.sourceCountValue + (root.sourceCountValue > 1 ? " sources" : " source"); color: root.muted; font.pixelSize: 11 }
                        }
                        Text { text: root.addSourceMode ? "Choisir un point d’impact" : "Propagation vue du dessus"; color: root.ink; font.family: "Bahnschrift"; font.pixelSize: 19; font.bold: true }

                        Item {
                            id: basinViewport
                            Layout.fillWidth: true; Layout.fillHeight: true; Layout.minimumHeight: 300

                            Canvas {
                                id: surfaceCanvas
                                objectName: "surfaceCanvas"
                                anchors.fill: parent
                                antialiasing: false
                                property real fieldLeft: 27
                                property real fieldTop: 17
                                property real fieldWidth: Math.max(1, width - fieldLeft - 17)
                                property real fieldHeight: Math.max(1, height - fieldTop - 17)
                                onWidthChanged: requestPaint()
                                onHeightChanged: requestPaint()

                                onPaint: {
                                    var context = getContext("2d")
                                    context.clearRect(0, 0, width, height)
                                    context.fillStyle = "#10161f"
                                    context.fillRect(fieldLeft - 5, fieldTop - 5, fieldWidth + 10, fieldHeight + 10)

                                    var columns = Math.max(1, root.gridColumns)
                                    var rows = Math.max(1, root.gridRows)
                                    var cellWidth = fieldWidth / columns
                                    var cellHeight = fieldHeight / rows
                                    for (var row = 0; row < rows; ++row) {
                                        for (var column = 0; column < columns; ++column) {
                                            var index = row * columns + column
                                            context.fillStyle = root.amplitudeColor(root.fieldValue(index))
                                            context.fillRect(fieldLeft + column * cellWidth, fieldTop + row * cellHeight, cellWidth + 0.6, cellHeight + 0.6)
                                        }
                                    }

                                    context.strokeStyle = "rgba(255,255,255,0.13)"
                                    context.lineWidth = 1
                                    for (var vertical = 1; vertical < 4; ++vertical) {
                                        context.beginPath()
                                        context.moveTo(fieldLeft + fieldWidth * vertical / 4, fieldTop)
                                        context.lineTo(fieldLeft + fieldWidth * vertical / 4, fieldTop + fieldHeight)
                                        context.stroke()
                                    }
                                    for (var horizontal = 1; horizontal < 4; ++horizontal) {
                                        context.beginPath()
                                        context.moveTo(fieldLeft, fieldTop + fieldHeight * horizontal / 4)
                                        context.lineTo(fieldLeft + fieldWidth, fieldTop + fieldHeight * horizontal / 4)
                                        context.stroke()
                                    }
                                    context.strokeStyle = "#d8e0eb"
                                    context.lineWidth = 2
                                    context.strokeRect(fieldLeft, fieldTop, fieldWidth, fieldHeight)
                                }

                                Connections {
                                    target: root.simulation
                                    ignoreUnknownSignals: true
                                    function onDataChanged() { surfaceCanvas.requestPaint() }
                                }
                            }

                            MouseArea {
                                id: surfaceMouseArea
                                objectName: "surfaceMouseArea"
                                anchors.fill: parent
                                acceptedButtons: Qt.LeftButton
                                preventStealing: true
                                onClicked: {
                                    if (!root.addSourceMode || !root.simulation || typeof root.simulation.addSource !== "function"
                                            || !root.pixelIsInField(mouse.x, mouse.y))
                                        return
                                    var coordinate = root.coordinateFromPixel(mouse.x, mouse.y)
                                    root.simulation.addSource(coordinate.x, coordinate.y)
                                    root.addSourceMode = false
                                }
                            }

                            Repeater {
                                model: root.sourceCountValue
                                delegate: Rectangle {
                                    required property int index
                                    objectName: "sourceMarker"
                                    property int sourceIndex: index
                                    property bool dragging: false
                                    property real dragX: 0
                                    property real dragY: 0
                                    property real grabOffsetX: width / 2
                                    property real grabOffsetY: height / 2
                                    width: 20
                                    height: 20
                                    radius: 10
                                    z: 4
                                    x: dragging ? dragX : root.sourcePixelX(sourceIndex) - width / 2
                                    y: dragging ? dragY : root.sourcePixelY(sourceIndex) - height / 2
                                    color: root.addSourceMode ? "#fff1d5" : root.orange
                                    border.color: "#ffffff"
                                    border.width: 2
                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: 5
                                        height: 5
                                        radius: 3
                                        color: "#592d2f"
                                    }
                                    MouseArea {
                                        anchors.fill: parent
                                        acceptedButtons: Qt.LeftButton
                                        preventStealing: true
                                        cursorShape: Qt.OpenHandCursor
                                        onPressed: function(mouse) {
                                            parent.dragging = true
                                            parent.grabOffsetX = mouse.x
                                            parent.grabOffsetY = mouse.y
                                            parent.dragX = parent.x
                                            parent.dragY = parent.y
                                            cursorShape = Qt.ClosedHandCursor
                                        }
                                        onPositionChanged: function(mouse) {
                                            if (!pressed)
                                                return
                                            var point = mapToItem(surfaceCanvas, mouse.x, mouse.y)
                                            var centerX = point.x + parent.width / 2 - parent.grabOffsetX
                                            var centerY = point.y + parent.height / 2 - parent.grabOffsetY
                                            parent.dragX = root.clamp(centerX - parent.width / 2,
                                                                      surfaceCanvas.fieldLeft - parent.width / 2,
                                                                      surfaceCanvas.fieldLeft + surfaceCanvas.fieldWidth - parent.width / 2)
                                            parent.dragY = root.clamp(centerY - parent.height / 2,
                                                                      surfaceCanvas.fieldTop - parent.height / 2,
                                                                      surfaceCanvas.fieldTop + surfaceCanvas.fieldHeight - parent.height / 2)
                                            root.moveSourceAt(parent.sourceIndex, centerX, centerY)
                                        }
                                        onReleased: {
                                            parent.dragging = false
                                            cursorShape = Qt.OpenHandCursor
                                        }
                                        onCanceled: parent.dragging = false
                                    }
                                }
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true; Layout.preferredHeight: 25; spacing: 8
                            Text { text: "−"; color: "#5ab3e8"; font.pixelSize: 16; font.bold: true }
                            Rectangle {
                                Layout.fillWidth: true; Layout.preferredHeight: 8; radius: 4
                                gradient: Gradient {
                                    orientation: Gradient.Horizontal
                                    GradientStop { position: 0.0; color: "#123d9a" }
                                    GradientStop { position: 0.5; color: "#62d8dc" }
                                    GradientStop { position: 0.72; color: "#ffae55" }
                                    GradientStop { position: 1.0; color: "#f56b74" }
                                }
                            }
                            Text { text: "0"; color: root.cyan; font.pixelSize: 11; font.bold: true }
                            Rectangle {
                                Layout.preferredWidth: 1
                                Layout.preferredHeight: 13
                                color: root.line
                            }
                            Text { text: "+"; color: root.positive; font.pixelSize: 16; font.bold: true }
                        }
                    }
                }
            }
        }
    }

    Connections {
        target: root.simulation
        ignoreUnknownSignals: true
        function onAmplitudeChanged() { root.parameterRevision++ }
        function onFrequencyChanged() { root.parameterRevision++ }
        function onDampingChanged() { root.parameterRevision++ }
        function onSourcesChanged() { root.sourceRevision++; surfaceCanvas.requestPaint() }
        function onRunningChanged() { root.runningRevision++ }
    }
}
