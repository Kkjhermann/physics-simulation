import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Controls.Basic 2.15
import QtQuick.Layouts 1.15
import "Thermo"

Rectangle {
    id: root
    objectName: "thermoRoomView"
    anchors.fill: parent
    color: "#0f1115"

    property var simulation: (typeof thermoSimulation !== "undefined") ? thermoSimulation : null
    property bool wide: width >= 1020
    property bool compact: width < 760
    property bool render3D: true

    property real roomWidthM: simulation ? finiteOr(simulation.roomWidth, 6) : 6
    property real roomDepthM: simulation ? finiteOr(simulation.roomDepth, 4) : 4
    property real initialTemperatureC: simulation ? finiteOr(simulation.initialTemperature, 20) : 20
    property real outsideTemperatureC: simulation ? finiteOr(simulation.outsideTemperature, 10) : 10
    property real sourceTemperatureC: simulation ? finiteOr(simulation.sourceTemperature, 45) : 45
    property real sourceXM: simulation ? finiteOr(simulation.sourceX, 0.25) : 0.25
    property real sourceYM: simulation ? finiteOr(simulation.sourceY, 0.5) : 0.5
    property real sourceRadiusM: simulation ? finiteOr(simulation.sourceRadius, 0.35) : 0.35
    property real thermalDiffusivityM2s: simulation ? finiteOr(simulation.thermalDiffusivity, 0.015) : 0.015
    property real wallExchangeRateS: simulation ? finiteOr(simulation.wallExchangeRate, 0) : 0
    property real simulationSpeed: simulation ? finiteOr(simulation.simulationSpeed, 60) : 60
    property bool sourceEnabled: simulation ? Boolean(simulation.sourceEnabled) : true
    property var temperatureField: simulation ? simulation.temperatures : []
    property int gridColumns: simulation ? Number(simulation.gridColumns) : 48
    property int gridRows: simulation ? Number(simulation.gridRows) : 32
    property real minimumTemperatureC: simulation ? finiteOr(simulation.minTemperature, initialTemperatureC) : initialTemperatureC
    property real maximumTemperatureC: simulation ? finiteOr(simulation.maxTemperature, initialTemperatureC) : initialTemperatureC
    property real averageTemperatureC: simulation ? finiteOr(simulation.averageTemperature, initialTemperatureC) : initialTemperatureC
    property real elapsedTimeS: simulation ? finiteOr(simulation.time, 0) : 0
    property bool running: simulation ? Boolean(simulation.running) : false

    property bool probeVisible: false
    property real probeTemperatureC: initialTemperatureC
    property real probeXM: 0
    property real probeYM: 0
    property color ink: "#f1f4f8"
    property color muted: "#8994a6"
    property color panel: "#1b1f2a"
    property color panelRaised: "#232938"
    property color line: "#30394a"
    property color orange: "#ffb45c"
    property color cyan: "#62d8dc"

    function finiteOr(value, fallback) {
        var number = Number(value)
        return isFinite(number) ? number : fallback
    }

    function clamp(value, minimum, maximum) {
        return Math.max(minimum, Math.min(maximum, value))
    }

    function setParameter(name, value) {
        if (simulation)
            simulation[name] = finiteOr(value, 0)
    }

    function setSourcePosition(x, y) {
        if (simulation && simulation.setSourcePosition)
            simulation.setSourcePosition(clamp(finiteOr(x, sourceXM), 0, 1),
                                         clamp(finiteOr(y, sourceYM), 0, 1))
    }

    function formatNumber(value, decimals) {
        var number = finiteOr(value, NaN)
        if (!isFinite(number))
            return "—"
        return number.toFixed(decimals)
    }

    function formatTemperature(value) {
        return formatNumber(value, 1) + " °C"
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

    function sourceDescription() {
        if (!sourceEnabled)
            return "Foyer désactivé"
        var difference = sourceTemperatureC - sourceLocalTemperature()
        if (difference > 1)
            return "Foyer plus chaud"
        if (difference < -1)
            return "Foyer plus froid"
        return "Foyer proche de l’équilibre"
    }

    // Fixed cold → neutral → warm stops keep both renderers comparable;
    // smoothstep interpolation avoids hard bands without stretching to min/max.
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

    // The active renderer owns its own normalized coordinate conversion. This
    // forwarding function keeps the existing API available to both renderers.
    function probeAt(pixelX, pixelY) {
        if (roomLoader.item && roomLoader.item.probeAtPixel)
            roomLoader.item.probeAtPixel(pixelX, pixelY)
    }

    Component.onDestruction: {
        if (simulation && simulation.stop)
            simulation.stop()
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: root.compact ? 12 : 20
        spacing: 16

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: root.compact ? 96 : 88
            radius: 18
            color: root.panel
            border.color: root.line
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: root.compact ? 16 : 20
                spacing: 18

                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 3
                    Text {
                        text: "THERMODYNAMIQUE"
                        color: root.orange
                        font.family: "Bahnschrift"
                        font.pixelSize: 11
                        font.bold: true
                        font.letterSpacing: 2
                    }
                    Text {
                        text: "Chaleur dans une pièce"
                        color: root.ink
                        font.family: "Bahnschrift"
                        font.pixelSize: root.compact ? 23 : 28
                        font.bold: true
                        elide: Text.ElideRight
                    }
                    Text {
                        visible: !root.compact
                        text: "Diffusion vue du dessus · champ de température en direct"
                        color: root.muted
                        font.family: "Segoe UI"
                        font.pixelSize: 13
                    }
                }

                Rectangle {
                    id: thermoRenderModeSelector
                    objectName: "thermoRenderModeSelector"
                    Layout.preferredWidth: root.compact ? 118 : 132
                    Layout.preferredHeight: 34
                    radius: 10
                    color: "#141923"
                    border.color: root.line

                    Row {
                        anchors.fill: parent
                        anchors.margins: 3
                        spacing: 2

                        Button {
                            id: render2dButton
                            width: (parent.width - 2) / 2
                            height: parent.height
                            text: "2D"
                            onClicked: root.render3D = false
                            contentItem: Text {
                                text: render2dButton.text
                                color: !root.render3D ? "#10231e" : root.muted
                                font.pixelSize: 11
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            background: Rectangle {
                                radius: 7
                                color: !root.render3D ? "#67e1ad" : "transparent"
                            }
                        }
                        Button {
                            id: render3dButton
                            width: (parent.width - 2) / 2
                            height: parent.height
                            text: "3D"
                            onClicked: root.render3D = true
                            contentItem: Text {
                                text: render3dButton.text
                                color: root.render3D ? "#10231e" : root.muted
                                font.pixelSize: 11
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                            background: Rectangle {
                                radius: 7
                                color: root.render3D ? "#67e1ad" : "transparent"
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredWidth: root.compact ? 108 : 132
                    Layout.preferredHeight: 32
                    radius: 16
                    color: root.running ? "#17392f" : "#252b36"
                    border.color: root.running ? "#2eaa7b" : root.line
                    Row {
                        anchors.centerIn: parent
                        spacing: 7
                        Rectangle {
                            width: 7
                            height: 7
                            radius: 4
                            color: root.running ? "#67e1ad" : root.muted
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: root.running ? "EN COURS" : "EN PAUSE"
                            color: root.running ? "#8ce8bf" : root.muted
                            font.family: "Segoe UI"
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
            contentHeight: pageContent.implicitHeight + 18
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: pageContent
                width: pageScroll.width
                spacing: 16

                GridLayout {
                    id: dashboard
                    Layout.fillWidth: true
                    columns: root.wide ? 2 : 1
                    columnSpacing: 16
                    rowSpacing: 16

                    Rectangle {
                        id: controlsPanel
                        Layout.fillWidth: true
                        Layout.fillHeight: root.wide
                        Layout.preferredWidth: root.wide ? 300 : -1
                        Layout.maximumWidth: root.wide ? 320 : 10000
                        Layout.preferredHeight: root.wide ? 600 : 760
                        radius: 18
                        color: root.panel
                        border.color: root.line

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 11

                            RowLayout {
                                Layout.fillWidth: true
                                Text {
                                    text: "RÉGLAGES"
                                    color: root.orange
                                    font.pixelSize: 11
                                    font.bold: true
                                    font.letterSpacing: 1.7
                                }
                                Item { Layout.fillWidth: true }
                                Text {
                                    text: root.formatNumber(root.elapsedTimeS, 1) + " s"
                                    color: root.muted
                                    font.pixelSize: 12
                                }
                            }
                            Text {
                                text: "Piloter la diffusion"
                                color: root.ink
                                font.family: "Bahnschrift"
                                font.pixelSize: 20
                                font.bold: true
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 7
                                Button {
                                    id: startButton
                                    objectName: "startButton"
                                    Layout.fillWidth: true
                                    text: "Démarrer"
                                    enabled: root.simulation !== null && !root.running
                                    onClicked: if (root.simulation) root.simulation.start()
                                    contentItem: Text {
                                        text: startButton.text
                                        color: startButton.enabled ? "#10231e" : root.muted
                                        font.pixelSize: 12
                                        font.bold: true
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    background: Rectangle {
                                        radius: 9
                                        color: startButton.enabled ? "#67e1ad" : "#2a323e"
                                    }
                                }
                                Button {
                                    id: pauseButton
                                    objectName: "pauseButton"
                                    Layout.fillWidth: true
                                    text: "Pause"
                                    enabled: root.simulation !== null && root.running
                                    onClicked: if (root.simulation) root.simulation.stop()
                                    contentItem: Text {
                                        text: pauseButton.text
                                        color: pauseButton.enabled ? root.ink : root.muted
                                        font.pixelSize: 12
                                        font.bold: true
                                        horizontalAlignment: Text.AlignHCenter
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    background: Rectangle {
                                        radius: 9
                                        color: pauseButton.enabled ? "#394252" : "#2a323e"
                                    }
                                }
                            }
                            Button {
                                id: resetButton
                                objectName: "resetButton"
                                Layout.fillWidth: true
                                Layout.preferredHeight: 32
                                text: "Réinitialiser"
                                enabled: root.simulation !== null
                                onClicked: if (root.simulation) root.simulation.reset()
                                contentItem: Text {
                                    text: resetButton.text
                                    color: resetButton.enabled ? root.muted : "#596476"
                                    font.pixelSize: 12
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                background: Rectangle {
                                    radius: 9
                                    color: "transparent"
                                    border.color: resetButton.enabled ? root.line : "#252c37"
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 1
                                color: root.line
                            }

                            Flickable {
                                id: controlsScroll
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                clip: true
                                contentWidth: width
                                contentHeight: controlContent.implicitHeight + 8
                                boundsBehavior: Flickable.StopAtBounds

                                ColumnLayout {
                                    id: controlContent
                                    width: controlsScroll.width
                                    spacing: 11

                                    Text {
                                        text: "SOURCE DE CHALEUR"
                                        color: root.muted
                                        font.pixelSize: 10
                                        font.bold: true
                                        font.letterSpacing: 1.4
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Foyer actif"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Switch {
                                            id: sourceEnabledSwitch
                                            objectName: "sourceEnabledSwitch"
                                            Layout.preferredWidth: 42
                                            Layout.preferredHeight: 24
                                            enabled: root.simulation !== null
                                            onToggled: root.setParameter("sourceEnabled", checked)
                                            indicator: Rectangle {
                                                x: 0
                                                y: (parent.height - height) / 2
                                                width: 38
                                                height: 20
                                                radius: 10
                                                color: sourceEnabledSwitch.checked ? "#3b806d" : "#303947"
                                                border.color: sourceEnabledSwitch.checked ? "#67e1ad" : root.line
                                                Rectangle {
                                                    x: sourceEnabledSwitch.checked ? parent.width - width - 3 : 3
                                                    y: 3
                                                    width: 14
                                                    height: 14
                                                    radius: 7
                                                    color: sourceEnabledSwitch.checked ? "#d8ffed" : root.muted
                                                }
                                            }
                                            Binding {
                                                target: sourceEnabledSwitch
                                                property: "checked"
                                                value: root.sourceEnabled
                                                when: !sourceEnabledSwitch.pressed
                                            }
                                        }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 6
                                        Button {
                                            id: hotPresetButton
                                            Layout.fillWidth: true
                                            text: "Chaud · 45 °C"
                                            enabled: root.simulation !== null
                                            onClicked: root.setParameter("sourceTemperature", 45)
                                            contentItem: Text { text: hotPresetButton.text; color: hotPresetButton.enabled ? root.orange : root.muted; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                            background: Rectangle { radius: 8; color: hotPresetButton.enabled ? "#34281f" : "#252c37"; border.color: hotPresetButton.enabled ? "#704c2c" : root.line }
                                        }
                                        Button {
                                            id: coldPresetButton
                                            Layout.fillWidth: true
                                            text: "Froid · 5 °C"
                                            enabled: root.simulation !== null
                                            onClicked: root.setParameter("sourceTemperature", 5)
                                            contentItem: Text { text: coldPresetButton.text; color: coldPresetButton.enabled ? root.cyan : root.muted; font.pixelSize: 11; horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter }
                                            background: Rectangle { radius: 8; color: coldPresetButton.enabled ? "#1e2e35" : "#252c37"; border.color: coldPresetButton.enabled ? "#315464" : root.line }
                                        }
                                    }

                                    Text { text: root.sourceDescription(); color: root.sourceEnabled ? (root.sourceTemperatureC >= root.sourceLocalTemperature() ? root.orange : root.cyan) : root.muted; font.pixelSize: 11 }

                                    // Source temperature
                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Température du foyer"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatTemperature(root.sourceTemperatureC); color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: sourceTemperatureSlider
                                        objectName: "sourceTemperatureSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: -20
                                        to: 60
                                        stepSize: 1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("sourceTemperature", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: sourceTemperatureSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.orange }
                                        handle: Rectangle { x: sourceTemperatureSlider.visualPosition * (sourceTemperatureSlider.width - width); y: sourceTemperatureSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: sourceTemperatureSlider.pressed ? "#ffe0ae" : root.orange; border.color: "#fff1d5" }
                                        Binding { target: sourceTemperatureSlider; property: "value"; value: root.clamp(root.sourceTemperatureC, sourceTemperatureSlider.from, sourceTemperatureSlider.to); when: !sourceTemperatureSlider.pressed }
                                    }

                                    // Initial and outside temperatures
                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Température initiale"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatTemperature(root.initialTemperatureC); color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: initialTemperatureSlider
                                        objectName: "initialTemperatureSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: -20
                                        to: 60
                                        stepSize: 1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("initialTemperature", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: initialTemperatureSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.cyan }
                                        handle: Rectangle { x: initialTemperatureSlider.visualPosition * (initialTemperatureSlider.width - width); y: initialTemperatureSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: initialTemperatureSlider.pressed ? "#b8f5f4" : root.cyan; border.color: "#e2ffff" }
                                        Binding { target: initialTemperatureSlider; property: "value"; value: root.clamp(root.initialTemperatureC, initialTemperatureSlider.from, initialTemperatureSlider.to); when: !initialTemperatureSlider.pressed }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Température extérieure"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatTemperature(root.outsideTemperatureC); color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: outsideTemperatureSlider
                                        objectName: "outsideTemperatureSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: -20
                                        to: 60
                                        stepSize: 1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("outsideTemperature", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: outsideTemperatureSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.cyan }
                                        handle: Rectangle { x: outsideTemperatureSlider.visualPosition * (outsideTemperatureSlider.width - width); y: outsideTemperatureSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: outsideTemperatureSlider.pressed ? "#b8f5f4" : root.cyan; border.color: "#e2ffff" }
                                        Binding { target: outsideTemperatureSlider; property: "value"; value: root.clamp(root.outsideTemperatureC, outsideTemperatureSlider.from, outsideTemperatureSlider.to); when: !outsideTemperatureSlider.pressed }
                                    }

                                    Text { text: "PIÈCE"; color: root.muted; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1.4; topPadding: 3 }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Largeur"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatNumber(root.roomWidthM, 1) + " m"; color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: roomWidthSlider
                                        objectName: "roomWidthSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: 3
                                        to: 12
                                        stepSize: 0.1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("roomWidth", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: roomWidthSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.orange }
                                        handle: Rectangle { x: roomWidthSlider.visualPosition * (roomWidthSlider.width - width); y: roomWidthSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: roomWidthSlider.pressed ? "#ffe0ae" : root.orange; border.color: "#fff1d5" }
                                        Binding { target: roomWidthSlider; property: "value"; value: root.clamp(root.roomWidthM, roomWidthSlider.from, roomWidthSlider.to); when: !roomWidthSlider.pressed }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Profondeur"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatNumber(root.roomDepthM, 1) + " m"; color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: roomDepthSlider
                                        objectName: "roomDepthSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: 3
                                        to: 12
                                        stepSize: 0.1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("roomDepth", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: roomDepthSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.orange }
                                        handle: Rectangle { x: roomDepthSlider.visualPosition * (roomDepthSlider.width - width); y: roomDepthSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: roomDepthSlider.pressed ? "#ffe0ae" : root.orange; border.color: "#fff1d5" }
                                        Binding { target: roomDepthSlider; property: "value"; value: root.clamp(root.roomDepthM, roomDepthSlider.from, roomDepthSlider.to); when: !roomDepthSlider.pressed }
                                    }

                                    Text { text: "DIFFUSION"; color: root.muted; font.pixelSize: 10; font.bold: true; font.letterSpacing: 1.4; topPadding: 3 }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Rayon du foyer"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatNumber(root.sourceRadiusM, 2) + " m"; color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: sourceRadiusSlider
                                        objectName: "sourceRadiusSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: 0.15
                                        to: 1
                                        stepSize: 0.01
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("sourceRadius", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: sourceRadiusSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.orange }
                                        handle: Rectangle { x: sourceRadiusSlider.visualPosition * (sourceRadiusSlider.width - width); y: sourceRadiusSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: sourceRadiusSlider.pressed ? "#ffe0ae" : root.orange; border.color: "#fff1d5" }
                                        Binding { target: sourceRadiusSlider; property: "value"; value: root.clamp(root.sourceRadiusM, sourceRadiusSlider.from, sourceRadiusSlider.to); when: !sourceRadiusSlider.pressed }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Diffusivité"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.formatNumber(root.thermalDiffusivityM2s, 4) + " m²/s"; color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: diffusivitySlider
                                        objectName: "diffusivitySlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: 0.00001
                                        to: 0.05
                                        stepSize: 0.00001
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("thermalDiffusivity", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: diffusivitySlider.visualPosition * parent.width; height: 4; radius: 2; color: root.cyan }
                                        handle: Rectangle { x: diffusivitySlider.visualPosition * (diffusivitySlider.width - width); y: diffusivitySlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: diffusivitySlider.pressed ? "#b8f5f4" : root.cyan; border.color: "#e2ffff" }
                                        Binding { target: diffusivitySlider; property: "value"; value: root.clamp(root.thermalDiffusivityM2s, diffusivitySlider.from, diffusivitySlider.to); when: !diffusivitySlider.pressed }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Murs"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: root.wallExchangeRateS > 0 ? "Échange faible" : "Isolés"; color: root.ink; font.pixelSize: 12; font.bold: true }
                                        Switch {
                                            id: insulationSwitch
                                            objectName: "insulationSwitch"
                                            Layout.preferredWidth: 42
                                            Layout.preferredHeight: 24
                                            enabled: root.simulation !== null
                                            onToggled: root.setParameter("wallExchangeRate", checked ? 0.005 : 0)
                                            indicator: Rectangle {
                                                x: 0; y: (parent.height - height) / 2; width: 38; height: 20; radius: 10
                                                color: insulationSwitch.checked ? "#3b806d" : "#303947"
                                                border.color: insulationSwitch.checked ? "#67e1ad" : root.line
                                                Rectangle { x: insulationSwitch.checked ? parent.width - width - 3 : 3; y: 3; width: 14; height: 14; radius: 7; color: insulationSwitch.checked ? "#d8ffed" : root.muted }
                                            }
                                            Binding { target: insulationSwitch; property: "checked"; value: root.wallExchangeRateS > 0; when: !insulationSwitch.pressed }
                                        }
                                    }
                                    Text { text: "Échange mural faible : 0,005 s⁻¹ (pas une valeur R)."; color: root.muted; font.pixelSize: 10; wrapMode: Text.WordWrap; Layout.fillWidth: true }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        Text { text: "Vitesse"; color: root.muted; font.pixelSize: 12 }
                                        Item { Layout.fillWidth: true }
                                        Text { text: "x" + root.formatNumber(root.simulationSpeed, 0); color: root.ink; font.pixelSize: 12; font.bold: true }
                                    }
                                    Slider {
                                        id: simulationSpeedSlider
                                        objectName: "simulationSpeedSlider"
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: 18
                                        from: 1
                                        to: 120
                                        stepSize: 1
                                        enabled: root.simulation !== null
                                        onMoved: root.setParameter("simulationSpeed", value)
                                        background: Rectangle { x: 0; y: parent.height / 2 - 2; width: parent.width; height: 4; radius: 2; color: "#2b3543" }
                                        contentItem: Rectangle { x: 0; y: parent.height / 2 - 2; width: simulationSpeedSlider.visualPosition * parent.width; height: 4; radius: 2; color: root.cyan }
                                        handle: Rectangle { x: simulationSpeedSlider.visualPosition * (simulationSpeedSlider.width - width); y: simulationSpeedSlider.height / 2 - height / 2; width: 13; height: 13; radius: 7; color: simulationSpeedSlider.pressed ? "#b8f5f4" : root.cyan; border.color: "#e2ffff" }
                                        Binding { target: simulationSpeedSlider; property: "value"; value: root.clamp(root.simulationSpeed, simulationSpeedSlider.from, simulationSpeedSlider.to); when: !simulationSpeedSlider.pressed }
                                    }

                                    Text {
                                        text: "Les changements de dimensions et de température initiale réinitialisent la pièce et arrêtent la simulation."
                                        color: root.muted
                                        font.pixelSize: 10
                                        wrapMode: Text.WordWrap
                                        Layout.fillWidth: true
                                        topPadding: 4
                                    }
                                }
                            }
                        }
                    }

                    Rectangle {
                        id: scenePanel
                        Layout.fillWidth: true
                        Layout.fillHeight: root.wide
                        Layout.minimumWidth: root.wide ? 500 : -1
                        Layout.preferredHeight: root.wide ? 600 : 580
                        radius: 18
                        color: root.panel
                        border.color: root.line

                        ColumnLayout {
                            anchors.fill: parent
                            anchors.margins: 16
                            spacing: 10

                            RowLayout {
                                Layout.fillWidth: true
                                Text {
                                    text: "CARTE THERMIQUE"
                                    color: root.orange
                                    font.pixelSize: 11
                                    font.bold: true
                                    font.letterSpacing: 1.7
                                }
                                Item { Layout.fillWidth: true }
                                Text {
                                    text: root.sourceDescription()
                                    color: root.sourceEnabled ? (root.sourceTemperatureC >= root.sourceLocalTemperature() ? root.orange : root.cyan) : root.muted
                                    font.pixelSize: 11
                                }
                            }
                            Text {
                                text: "Propagation dans la pièce"
                                color: root.ink
                                font.family: "Bahnschrift"
                                font.pixelSize: 20
                                font.bold: true
                            }

                            Item {
                                id: roomViewport
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.minimumHeight: 330
                                Loader {
                                    id: roomLoader
                                    anchors.fill: parent
                                    asynchronous: false
                                    sourceComponent: root.render3D ? thermo3DComponent : thermo2DComponent
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 7
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 54
                                    radius: 11
                                    color: root.panelRaised
                                    border.color: root.line
                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        spacing: 3
                                        Text { text: "MIN"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                        Text { text: root.formatTemperature(root.minimumTemperatureC); color: root.cyan; font.pixelSize: 14; font.bold: true }
                                    }
                                }
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 54
                                    radius: 11
                                    color: root.panelRaised
                                    border.color: root.line
                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        spacing: 3
                                        Text { text: "MOY"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                        Text { text: root.formatTemperature(root.averageTemperatureC); color: root.ink; font.pixelSize: 14; font.bold: true }
                                    }
                                }
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 54
                                    radius: 11
                                    color: root.panelRaised
                                    border.color: root.line
                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        spacing: 3
                                        Text { text: "MAX"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                        Text { text: root.formatTemperature(root.maximumTemperatureC); color: root.orange; font.pixelSize: 14; font.bold: true }
                                    }
                                }
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 54
                                    radius: 11
                                    color: root.panelRaised
                                    border.color: root.line
                                    Column {
                                        anchors.fill: parent
                                        anchors.margins: 9
                                        spacing: 3
                                        Text { text: "TEMPS"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                        Text { text: root.formatNumber(root.elapsedTimeS, 1) + " s"; color: root.ink; font.pixelSize: 14; font.bold: true }
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 12
                                Rectangle {
                                    Layout.preferredWidth: 170
                                    Layout.preferredHeight: 12
                                    radius: 6
                                    gradient: Gradient {
                                        GradientStop { position: 0.0; color: "#24508e" }
                                        GradientStop { position: 0.1875; color: "#2e8db5" }
                                        GradientStop { position: 0.3125; color: "#62d8dc" }
                                        GradientStop { position: 0.5; color: "#d8d7bd" }
                                        GradientStop { position: 0.75; color: "#ffb45c" }
                                        GradientStop { position: 1.0; color: "#c94b48" }
                                    }
                                }
                                Text { text: "−20 °C"; color: root.muted; font.pixelSize: 10 }
                                Text { text: "20 °C"; color: root.muted; font.pixelSize: 10 }
                                Text { text: "60 °C"; color: root.muted; font.pixelSize: 10 }
                                Item { Layout.fillWidth: true }
                            }
                            Text {
                                Layout.fillWidth: true
                                text: "Diffusion 2D simplifiée · sans circulation d’air · temps accéléré x" + root.formatNumber(root.simulationSpeed, 0)
                                color: root.muted
                                font.pixelSize: 10
                                wrapMode: Text.WordWrap
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: thermo2DComponent

        Item {
            id: thermo2dView
            objectName: "thermo2dView"

            function probeAtPixel(pixelX, pixelY) {
                var inside = pixelX >= roomCanvas.roomLeft && pixelX <= roomCanvas.roomLeft + roomCanvas.roomPixelWidth
                        && pixelY >= roomCanvas.roomTop && pixelY <= roomCanvas.roomTop + roomCanvas.roomPixelHeight
                if (!inside) {
                    root.probeVisible = false
                    return
                }

                var x = root.clamp((pixelX - roomCanvas.roomLeft) / roomCanvas.roomPixelWidth, 0, 0.999999)
                var y = root.clamp((pixelY - roomCanvas.roomTop) / roomCanvas.roomPixelHeight, 0, 0.999999)
                var column = root.clamp(Math.floor(x * root.gridColumns), 0, Math.max(0, root.gridColumns - 1))
                var row = root.clamp(Math.floor(y * root.gridRows), 0, Math.max(0, root.gridRows - 1))
                root.probeXM = x * root.roomWidthM
                root.probeYM = y * root.roomDepthM
                root.probeTemperatureC = root.fieldAt(row * root.gridColumns + column)
                root.probeVisible = true
            }

            function requestPaint() { roomCanvas.requestPaint() }

            Canvas {
                id: roomCanvas
                objectName: "roomHeatmap"
                anchors.fill: parent
                property real roomScale: Math.max(0.1, Math.min((width - 62) / Math.max(0.01, root.roomWidthM), (height - 54) / Math.max(0.01, root.roomDepthM)))
                property real roomPixelWidth: root.roomWidthM * roomScale
                property real roomPixelHeight: root.roomDepthM * roomScale
                property real roomLeft: 40 + Math.max(0, (width - 62 - roomPixelWidth) / 2)
                property real roomTop: 20 + Math.max(0, (height - 54 - roomPixelHeight) / 2)

                onWidthChanged: requestPaint()
                onHeightChanged: requestPaint()

                onPaint: {
                    var context = getContext("2d")
                    context.clearRect(0, 0, width, height)
                    var left = roomLeft
                    var top = roomTop
                    context.fillStyle = "#10161f"
                    context.fillRect(left, top, roomPixelWidth, roomPixelHeight)

                    var columns = Math.max(1, root.gridColumns)
                    var rows = Math.max(1, root.gridRows)
                    var cellWidth = roomPixelWidth / columns
                    var cellHeight = roomPixelHeight / rows
                    var field = root.temperatureField || []
                    for (var row = 0; row < rows; ++row) {
                        for (var column = 0; column < columns; ++column) {
                            var fieldIndex = row * columns + column
                            var temperature = fieldIndex < field.length ? Number(field[fieldIndex]) : root.initialTemperatureC
                            context.fillStyle = root.temperatureColor(temperature)
                            context.fillRect(left + column * cellWidth, top + row * cellHeight, cellWidth + 0.6, cellHeight + 0.6)
                        }
                    }

                    context.strokeStyle = "#e0e6ee"
                    context.lineWidth = 3
                    context.strokeRect(left, top, roomPixelWidth, roomPixelHeight)
                    context.strokeStyle = "#ffffff35"
                    context.lineWidth = 1
                    for (var vertical = 1; vertical < 4; ++vertical) {
                        context.beginPath()
                        context.moveTo(left + roomPixelWidth * vertical / 4, top)
                        context.lineTo(left + roomPixelWidth * vertical / 4, top + roomPixelHeight)
                        context.stroke()
                    }
                    for (var horizontal = 1; horizontal < 3; ++horizontal) {
                        context.beginPath()
                        context.moveTo(left, top + roomPixelHeight * horizontal / 3)
                        context.lineTo(left + roomPixelWidth, top + roomPixelHeight * horizontal / 3)
                        context.stroke()
                    }

                    if (root.sourceEnabled) {
                        var sourcePixelX = left + root.sourceXM * roomPixelWidth
                        var sourcePixelY = top + root.sourceYM * roomPixelHeight
                        context.beginPath()
                        context.arc(sourcePixelX, sourcePixelY, Math.max(10, root.sourceRadiusM * roomScale), 0, Math.PI * 2)
                        context.fillStyle = root.sourceTemperatureC >= root.sourceLocalTemperature() ? "rgba(255,180,92,0.22)" : "rgba(98,216,220,0.22)"
                        context.fill()
                        context.strokeStyle = root.sourceTemperatureC >= root.sourceLocalTemperature() ? "#ffcf86" : "#9deff0"
                        context.lineWidth = 1
                        context.stroke()
                    }

                    context.fillStyle = "#d8e0eb"
                    context.font = "12px Segoe UI"
                    context.textAlign = "center"
                    context.fillText(root.formatNumber(root.roomWidthM, 1) + " m", left + roomPixelWidth / 2, top + roomPixelHeight + 24)
                    context.save()
                    context.translate(left - 24, top + roomPixelHeight / 2)
                    context.rotate(-Math.PI / 2)
                    context.fillText(root.formatNumber(root.roomDepthM, 1) + " m", 0, 0)
                    context.restore()
                }
            }

            MouseArea {
                id: roomInteraction
                objectName: "roomInteraction"
                anchors.fill: parent
                hoverEnabled: true
                preventStealing: true
                onPositionChanged: function(mouse) { thermo2dView.probeAtPixel(mouse.x, mouse.y) }
                onEntered: thermo2dView.probeAtPixel(mouseX, mouseY)
                onExited: root.probeVisible = false
                onClicked: {
                    if (mouse.x >= roomCanvas.roomLeft && mouse.x <= roomCanvas.roomLeft + roomCanvas.roomPixelWidth
                            && mouse.y >= roomCanvas.roomTop && mouse.y <= roomCanvas.roomTop + roomCanvas.roomPixelHeight) {
                        root.setSourcePosition((mouse.x - roomCanvas.roomLeft) / roomCanvas.roomPixelWidth,
                                               (mouse.y - roomCanvas.roomTop) / roomCanvas.roomPixelHeight)
                    }
                }
            }

            Rectangle {
                id: sourceMarker
                objectName: "sourceHitArea"
                property bool dragging: false
                width: 32
                height: 32
                radius: 16
                z: 4
                visible: root.sourceEnabled
                color: root.sourceTemperatureC >= root.sourceLocalTemperature() ? "#ffbd61" : "#65dce3"
                border.color: "#ffffff"
                border.width: 2
                Binding { target: sourceMarker; property: "x"; value: roomCanvas.roomLeft + root.sourceXM * roomCanvas.roomPixelWidth - sourceMarker.width / 2; when: !sourceMarker.dragging }
                Binding { target: sourceMarker; property: "y"; value: roomCanvas.roomTop + root.sourceYM * roomCanvas.roomPixelHeight - sourceMarker.height / 2; when: !sourceMarker.dragging }
                Text { anchors.centerIn: parent; text: root.sourceTemperatureC >= root.sourceLocalTemperature() ? "＋" : "−"; color: "#17202a"; font.pixelSize: 18; font.bold: true }
                MouseArea {
                    id: sourceMarkerMouseArea
                    anchors.fill: parent
                    objectName: "sourceMarkerDragArea"
                    cursorShape: Qt.OpenHandCursor
                    onPressed: { sourceMarker.dragging = true; cursorShape = Qt.ClosedHandCursor }
                    onPositionChanged: {
                        if (pressed) {
                            var nextX = root.clamp((sourceMarker.x + mouse.x - roomCanvas.roomLeft) / roomCanvas.roomPixelWidth, 0, 1)
                            var nextY = root.clamp((sourceMarker.y + mouse.y - roomCanvas.roomTop) / roomCanvas.roomPixelHeight, 0, 1)
                            root.setSourcePosition(nextX, nextY)
                            sourceMarker.x = roomCanvas.roomLeft + nextX * roomCanvas.roomPixelWidth - sourceMarker.width / 2
                            sourceMarker.y = roomCanvas.roomTop + nextY * roomCanvas.roomPixelHeight - sourceMarker.height / 2
                        }
                    }
                    onReleased: { sourceMarker.dragging = false; cursorShape = Qt.OpenHandCursor }
                    onCanceled: sourceMarker.dragging = false
                }
            }

            Rectangle {
                visible: root.probeVisible
                z: 5
                x: root.clamp(roomCanvas.roomLeft + root.probeXM / Math.max(0.01, root.roomWidthM) * roomCanvas.roomPixelWidth + 12, 6, parent.width - width - 6)
                y: root.clamp(roomCanvas.roomTop + root.probeYM / Math.max(0.01, root.roomDepthM) * roomCanvas.roomPixelHeight - height - 8, 6, parent.height - height - 6)
                width: 142
                height: 52
                radius: 10
                color: "#151b24e8"
                border.color: root.line
                Column {
                    anchors.fill: parent
                    anchors.margins: 9
                    spacing: 2
                    Text { text: root.formatTemperature(root.probeTemperatureC); color: root.ink; font.pixelSize: 14; font.bold: true }
                    Text { text: root.formatNumber(root.probeXM, 1) + " m · " + root.formatNumber(root.probeYM, 1) + " m"; color: root.muted; font.pixelSize: 10 }
                }
            }
        }
    }

    Component {
        id: thermo3DComponent

        Thermo3DView {
            anchors.fill: parent
            simulation: root.simulation
            roomWidthM: root.roomWidthM
            roomDepthM: root.roomDepthM
            initialTemperatureC: root.initialTemperatureC
            sourceTemperatureC: root.sourceTemperatureC
            sourceXM: root.sourceXM
            sourceYM: root.sourceYM
            sourceRadiusM: root.sourceRadiusM
            sourceEnabled: root.sourceEnabled
            temperatureField: root.temperatureField
            gridColumns: root.gridColumns
            gridRows: root.gridRows
            minimumTemperatureC: root.minimumTemperatureC
            maximumTemperatureC: root.maximumTemperatureC
            averageTemperatureC: root.averageTemperatureC
            setSourcePosition: root.setSourcePosition
        }
    }

    Connections {
        target: root.simulation
        ignoreUnknownSignals: true
        function onFieldChanged() {
            if (roomLoader.item && roomLoader.item.requestPaint)
                roomLoader.item.requestPaint()
        }
        function onParametersChanged() {
            if (roomLoader.item && roomLoader.item.requestPaint)
                roomLoader.item.requestPaint()
        }
    }
}
