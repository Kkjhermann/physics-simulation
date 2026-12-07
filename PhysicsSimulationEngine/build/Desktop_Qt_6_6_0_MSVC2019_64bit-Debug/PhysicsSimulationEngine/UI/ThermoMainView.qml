import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    anchors.fill: parent
    color: "#0d1016"

    // thermoSimulation is supplied by the application context. There is no
    // local fallback model: the empty state only keeps the view inspectable
    // while the context is being assembled.
    property var simulation: (typeof thermoSimulation !== "undefined") ? thermoSimulation : null
    property bool wide: width >= 1050
    property bool compact: width < 760
    property string selectedModel: "Ideal gas"

    property real temperatureK: simulation ? numberOr(simulation.temperature, 0) : 0
    property real pressurePa: simulation ? numberOr(simulation.pressure, 0) : 0
    property real volumeM3: simulation ? numberOr(simulation.volume, 0) : 0
    property real amountMol: simulation ? numberOr(simulation.amount, 0) : 0
    property real heatInputW: simulation ? numberOr(simulation.heatInput, 0) : 0
    property real volumeRateM3s: simulation ? numberOr(simulation.volumeRate, 0) : 0
    property real ambientTemperatureK: simulation ? numberOr(simulation.ambientTemperature, 0) : 0
    property real heatTransferWPerK: simulation ? numberOr(simulation.heatTransferCoefficient, 0) : 0
    property real internalEnergyJ: simulation ? numberOr(simulation.internalEnergy, 0) : 0
    property real heatTransferredJ: simulation ? numberOr(simulation.heatTransferred, 0) : 0
    property real workJ: simulation ? numberOr(simulation.work, 0) : 0
    property real elapsedTimeS: simulation ? numberOr(simulation.time, 0) : 0
    property bool simulationRunning: simulation ? Boolean(simulation.running) : false
    property var pressureHistory: simulation ? simulation.pressureHistory : []
    property var volumeHistory: simulation ? simulation.volumeHistory : []
    property var temperatureHistory: simulation ? simulation.tempHistory : []

    function numberOr(value, fallback) {
        var result = Number(value)
        return isFinite(result) ? result : fallback
    }

    function clamp(value, low, high) {
        return Math.max(low, Math.min(high, value))
    }

    function formatValue(value, decimals) {
        var result = numberOr(value, NaN)
        if (!isFinite(result))
            return "—"

        var absolute = Math.abs(result)
        if (absolute >= 1000000 || (absolute > 0 && absolute < 0.001)) {
            return result.toExponential(2)
        }
        return result.toFixed(decimals)
    }

    function formatSigned(value, decimals) {
        var result = numberOr(value, NaN)
        if (!isFinite(result))
            return "—"
        return (result > 0 ? "+" : "") + formatValue(result, decimals)
    }

    function volumeRatio() {
        var history = volumeHistory || []
        var minimum = Number.POSITIVE_INFINITY
        var maximum = Number.NEGATIVE_INFINITY
        for (var i = 0; i < history.length; ++i) {
            var sample = Number(history[i])
            if (isFinite(sample)) {
                minimum = Math.min(minimum, sample)
                maximum = Math.max(maximum, sample)
            }
        }

        var current = volumeM3
        if (minimum !== Number.POSITIVE_INFINITY && maximum - minimum > 0)
            return clamp((current - minimum) / (maximum - minimum), 0.08, 0.92)

        // With one or no samples, preserve a useful visual position without
        // inventing a second backend value.
        return current > 0 ? 0.52 : 0.18
    }

    property real pistonRatio: volumeRatio()
    property real heatIntensity: clamp(Math.abs(heatInputW) / 1000, 0.08, 1)
    property color accent: "#ffb45c"
    property color cyan: "#62d8dc"
    property color ink: "#eef2f7"
    property color muted: "#8490a3"
    property color panel: "#171c25"
    property color panelRaised: "#202734"
    property color line: "#2e3849"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: root.compact ? 12 : 20
        spacing: 16

        Rectangle {
            id: header
            Layout.fillWidth: true
            Layout.preferredHeight: root.compact ? 112 : 88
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
                        text: "THERMODYNAMICS LAB"
                        color: root.accent
                        font.family: "Bahnschrift"
                        font.pixelSize: 11
                        font.bold: true
                        font.letterSpacing: 2.2
                    }

                    Text {
                        text: "Ideal Gas · Piston"
                        color: root.ink
                        font.family: "Bahnschrift"
                        font.pixelSize: root.compact ? 24 : 28
                        font.bold: true
                        elide: Text.ElideRight
                    }

                    Text {
                        visible: !root.compact
                        text: "A live view of heat, work and state change"
                        color: root.muted
                        font.family: "Segoe UI"
                        font.pixelSize: 13
                    }
                }

                Rectangle {
                    Layout.preferredWidth: root.compact ? 156 : 188
                    Layout.preferredHeight: 46
                    radius: 12
                    color: root.panelRaised
                    border.color: root.line

                    ComboBox {
                        id: modelSelector
                        anchors.fill: parent
                        anchors.margins: 3
                        model: ["Ideal gas", "Piston"]
                        currentIndex: 0
                        onActivated: root.selectedModel = currentText

                        background: Rectangle {
                            radius: 10
                            color: "transparent"
                        }

                        contentItem: Text {
                            text: modelSelector.displayText
                            color: root.ink
                            font.family: "Segoe UI"
                            font.pixelSize: 14
                            verticalAlignment: Text.AlignVCenter
                            leftPadding: 11
                        }

                        indicator: Text {
                            x: modelSelector.width - width - 12
                            y: (modelSelector.height - height) / 2
                            text: "⌄"
                            color: root.muted
                            font.pixelSize: 18
                        }

                        delegate: ItemDelegate {
                            width: modelSelector.width
                            contentItem: Text {
                                text: modelData
                                color: root.ink
                                font.pixelSize: 14
                                verticalAlignment: Text.AlignVCenter
                                leftPadding: 12
                            }
                            background: Rectangle {
                                color: parent.hovered ? root.panelRaised : root.panel
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredWidth: root.compact ? 92 : 108
                    Layout.preferredHeight: 32
                    radius: 16
                    color: root.simulationRunning ? "#17392f" : "#252b36"
                    border.color: root.simulationRunning ? "#2eaa7b" : root.line

                    Row {
                        anchors.centerIn: parent
                        spacing: 7
                        Rectangle {
                            width: 7
                            height: 7
                            radius: 4
                            color: root.simulationRunning ? "#67e1ad" : root.muted
                            anchors.verticalCenter: parent.verticalCenter
                        }
                        Text {
                            text: root.simulationRunning ? "LIVE" : "READY"
                            color: root.simulationRunning ? "#8ce8bf" : root.muted
                            font.family: "Segoe UI"
                            font.pixelSize: 11
                            font.bold: true
                        }
                    }
                }
            }
        }

        Flickable {
            id: dashboardScroll
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            contentWidth: width
            contentHeight: dashboard.implicitHeight + 18
            boundsBehavior: Flickable.StopAtBounds

            GridLayout {
                id: dashboard
                width: dashboardScroll.width
                columns: root.wide ? 3 : 1
                columnSpacing: 16
                rowSpacing: 16

                Rectangle {
                    id: controlsPanel
                    Layout.fillWidth: true
                    Layout.fillHeight: root.wide
                    Layout.preferredWidth: root.wide ? 252 : -1
                    Layout.preferredHeight: root.wide ? 548 : 360
                    Layout.maximumWidth: root.wide ? 280 : 10000
                    radius: 18
                    color: root.panel
                    border.color: root.line

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 12

                        Text {
                            text: "CONTROL DESK"
                            color: root.accent
                            font.family: "Segoe UI"
                            font.pixelSize: 11
                            font.bold: true
                            font.letterSpacing: 1.7
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8
                            Text {
                                text: "Simulation"
                                color: root.ink
                                font.family: "Bahnschrift"
                                font.pixelSize: 20
                                font.bold: true
                            }
                            Item { Layout.fillWidth: true }
                            Text {
                                text: root.simulationRunning ? "running" : "paused"
                                color: root.simulationRunning ? "#67e1ad" : root.muted
                                font.pixelSize: 12
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 1
                            color: root.line
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 7

                            Button {
                                id: startButton
                                Layout.fillWidth: true
                                text: "Start"
                                enabled: root.simulation !== null && !root.simulationRunning
                                onClicked: if (root.simulation) root.simulation.start()
                                contentItem: Text {
                                    text: startButton.text
                                    color: startButton.enabled ? "#10231e" : root.muted
                                    font.bold: true
                                    font.pixelSize: 13
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                background: Rectangle {
                                    radius: 9
                                    color: startButton.enabled ? "#67e1ad" : "#2a323e"
                                }
                            }

                            Button {
                                id: stopButton
                                Layout.fillWidth: true
                                text: "Stop"
                                enabled: root.simulation !== null && root.simulationRunning
                                onClicked: if (root.simulation) root.simulation.stop()
                                contentItem: Text {
                                    text: stopButton.text
                                    color: stopButton.enabled ? root.ink : root.muted
                                    font.bold: true
                                    font.pixelSize: 13
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                background: Rectangle {
                                    radius: 9
                                    color: stopButton.enabled ? "#394252" : "#2a323e"
                                }
                            }
                        }

                        Button {
                            id: resetButton
                            Layout.fillWidth: true
                            Layout.preferredHeight: 34
                            text: "Reset experiment"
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

                        Text {
                            text: "LIVE INPUTS"
                            color: root.muted
                            font.pixelSize: 10
                            font.bold: true
                            font.letterSpacing: 1.4
                            topPadding: 5
                        }

                        GridLayout {
                            Layout.fillWidth: true
                            columns: 2
                            rowSpacing: 10
                            columnSpacing: 8

                            Text { text: "Heat input"; color: root.muted; font.pixelSize: 12 }
                            Text { text: root.formatValue(root.heatInputW, 1) + " W"; color: root.ink; font.pixelSize: 12; horizontalAlignment: Text.AlignRight; Layout.fillWidth: true }
                            Text { text: "Volume rate"; color: root.muted; font.pixelSize: 12 }
                            Text { text: root.formatValue(root.volumeRateM3s, 3) + " m³/s"; color: root.ink; font.pixelSize: 12; horizontalAlignment: Text.AlignRight; Layout.fillWidth: true }
                            Text { text: "Ambient"; color: root.muted; font.pixelSize: 12 }
                            Text { text: root.formatValue(root.ambientTemperatureK, 1) + " K"; color: root.ink; font.pixelSize: 12; horizontalAlignment: Text.AlignRight; Layout.fillWidth: true }
                            Text { text: "Transfer coeff."; color: root.muted; font.pixelSize: 12 }
                            Text { text: root.formatValue(root.heatTransferWPerK, 2) + " W/K"; color: root.ink; font.pixelSize: 12; horizontalAlignment: Text.AlignRight; Layout.fillWidth: true }
                        }

                        Item { Layout.fillHeight: true; Layout.minimumHeight: 8 }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 54
                            radius: 12
                            color: root.heatInputW >= 0 ? "#34281f" : "#1e2e35"
                            border.color: root.heatInputW >= 0 ? "#704c2c" : "#315464"

                            Column {
                                anchors.fill: parent
                                anchors.margins: 10
                                spacing: 4
                                Text {
                                    text: root.heatInputW >= 0 ? "HEAT ADDED" : "HEAT RELEASED"
                                    color: root.heatInputW >= 0 ? root.accent : root.cyan
                                    font.pixelSize: 10
                                    font.bold: true
                                }
                                Text {
                                    text: root.formatSigned(root.heatInputW, 1) + " W"
                                    color: root.ink
                                    font.pixelSize: 15
                                    font.bold: true
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: simulationPanel
                    Layout.fillWidth: true
                    Layout.fillHeight: root.wide
                    Layout.minimumWidth: root.wide ? 380 : -1
                    Layout.preferredHeight: root.wide ? 548 : 500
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
                                text: "CYLINDER / PISTON"
                                color: root.accent
                                font.pixelSize: 11
                                font.bold: true
                                font.letterSpacing: 1.7
                            }
                            Item { Layout.fillWidth: true }
                            Text {
                                text: root.formatValue(root.elapsedTimeS, 1) + " s"
                                color: root.muted
                                font.pixelSize: 12
                            }
                        }

                        Text {
                            text: "Pressure–volume state"
                            color: root.ink
                            font.family: "Bahnschrift"
                            font.pixelSize: 20
                            font.bold: true
                        }

                        Item {
                            id: cylinderArea
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.minimumHeight: 320

                            Rectangle {
                                id: cylinder
                                property real pistonTravel: Math.max(90, height - 104)
                                width: Math.max(170, Math.min(255, parent.width * 0.47))
                                height: Math.max(230, Math.min(420, parent.height - 46))
                                anchors.horizontalCenter: parent.horizontalCenter
                                anchors.verticalCenter: parent.verticalCenter
                                radius: 20
                                color: "#121821"
                                border.color: "#556477"
                                border.width: 2

                                Rectangle {
                                    anchors.fill: parent
                                    anchors.margins: 8
                                    radius: 14
                                    color: "#0b1017"
                                    border.color: "#263344"
                                }

                                Rectangle {
                                    id: gasVolume
                                    x: 10
                                    y: piston.y + piston.height
                                    width: parent.width - 20
                                    height: Math.max(0, parent.height - y - 10)
                                    radius: 12
                                    opacity: 0.96
                                    gradient: Gradient {
                                        GradientStop { position: 0.0; color: root.heatInputW >= 0 ? "#74472c" : "#285464" }
                                        GradientStop { position: 1.0; color: "#18242e" }
                                    }
                                }

                                Rectangle {
                                    id: piston
                                    x: 12
                                    y: 18 + (1 - root.pistonRatio) * cylinder.pistonTravel
                                    width: parent.width - 24
                                    height: 24
                                    radius: 7
                                    color: "#b9c5d2"
                                    border.color: "#f4c47b"
                                    border.width: 1
                                    Behavior on y {
                                        NumberAnimation { duration: 700; easing.type: Easing.InOutCubic }
                                    }

                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: parent.width - 24
                                        height: 3
                                        radius: 2
                                        color: "#f7d39d"
                                    }
                                }

                                Rectangle {
                                    x: parent.width / 2 - 5
                                    y: 2
                                    width: 10
                                    height: piston.y + 8
                                    radius: 5
                                    color: "#7f8b9b"
                                    opacity: 0.85
                                }

                                Rectangle {
                                    x: parent.width / 2 - 34
                                    y: parent.height - 12
                                    width: 68
                                    height: 16
                                    radius: 8
                                    color: root.heatInputW >= 0 ? "#9b552b" : "#2c6b78"
                                    opacity: 0.9
                                }

                                Repeater {
                                    model: 5
                                    delegate: Item {
                                        property real startY: cylinder.height - 22
                                        x: cylinder.width / 2 - 30 + index * 15
                                        y: startY
                                        width: 12
                                        height: 26
                                        visible: root.simulationRunning && Math.abs(root.heatInputW) > 0.001
                                        opacity: root.heatIntensity

                                        Rectangle {
                                            anchors.horizontalCenter: parent.horizontalCenter
                                            width: 5
                                            height: 18
                                            radius: 3
                                            color: root.heatInputW >= 0 ? root.accent : root.cyan
                                        }
                                        Rectangle {
                                            x: 3
                                            y: 0
                                            width: 7
                                            height: 7
                                            rotation: 45
                                            color: root.heatInputW >= 0 ? root.accent : root.cyan
                                        }

                                        SequentialAnimation on y {
                                            running: root.simulationRunning && Math.abs(root.heatInputW) > 0.001
                                            loops: Animation.Infinite
                                            PauseAnimation { duration: index * 135 }
                                            NumberAnimation { from: cylinder.height - 24; to: cylinder.height * 0.25; duration: 1200; easing.type: Easing.OutCubic }
                                            PauseAnimation { duration: 180 }
                                        }
                                    }
                                }
                            }

                            Column {
                                anchors.left: cylinder.right
                                anchors.leftMargin: 18
                                anchors.verticalCenter: cylinder.verticalCenter
                                spacing: 8

                                Text { text: "T"; color: root.accent; font.bold: true; font.pixelSize: 11 }
                                Text { text: root.formatValue(root.temperatureK, 1) + " K"; color: root.ink; font.bold: true; font.pixelSize: 16 }
                                Rectangle { width: 58; height: 1; color: root.line }
                                Text { text: "n"; color: root.cyan; font.bold: true; font.pixelSize: 11 }
                                Text { text: root.formatValue(root.amountMol, 3) + " mol"; color: root.ink; font.bold: true; font.pixelSize: 14 }
                            }

                            Text {
                                anchors.horizontalCenter: cylinder.horizontalCenter
                                anchors.bottom: cylinder.bottom
                                anchors.bottomMargin: -28
                                text: root.heatInputW >= 0 ? "Q  IN" : "Q  OUT"
                                color: root.heatInputW >= 0 ? root.accent : root.cyan
                                font.pixelSize: 11
                                font.bold: true
                                font.letterSpacing: 1.4
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 36
                            spacing: 8
                            Text {
                                text: "Volume"
                                color: root.muted
                                font.pixelSize: 12
                            }
                            ProgressBar {
                                id: volumeBar
                                Layout.fillWidth: true
                                from: 0
                                to: 1
                                value: root.pistonRatio
                                background: Rectangle { implicitHeight: 5; radius: 3; color: "#2b3543" }
                                contentItem: Item {
                                    Rectangle {
                                        width: volumeBar.visualPosition * parent.width
                                        height: 5
                                        radius: 3
                                        color: root.cyan
                                    }
                                }
                            }
                            Text {
                                text: root.formatValue(root.volumeM3, 4) + " m³"
                                color: root.ink
                                font.pixelSize: 12
                                Layout.preferredWidth: 82
                                horizontalAlignment: Text.AlignRight
                            }
                        }
                    }
                }

                Rectangle {
                    id: metricsPanel
                    Layout.fillWidth: true
                    Layout.fillHeight: root.wide
                    Layout.preferredWidth: root.wide ? 286 : -1
                    Layout.maximumWidth: root.wide ? 320 : 10000
                    Layout.preferredHeight: root.wide ? 600 : 650
                    radius: 18
                    color: root.panel
                    border.color: root.line

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 9

                        Text {
                            text: "READOUT"
                            color: root.accent
                            font.pixelSize: 11
                            font.bold: true
                            font.letterSpacing: 1.7
                        }
                        Text {
                            text: "State variables"
                            color: root.ink
                            font.family: "Bahnschrift"
                            font.pixelSize: 20
                            font.bold: true
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 68
                                radius: 12
                                color: "#242a35"
                                border.color: "#384355"
                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 3
                                    Text { text: "TEMPERATURE"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                    Text { text: root.formatValue(root.temperatureK, 1); color: root.accent; font.pixelSize: 18; font.bold: true }
                                    Text { text: "K"; color: root.muted; font.pixelSize: 10 }
                                }
                            }
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 68
                                radius: 12
                                color: "#242a35"
                                border.color: "#384355"
                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 10
                                    spacing: 3
                                    Text { text: "PRESSURE"; color: root.muted; font.pixelSize: 9; font.bold: true }
                                    Text { text: root.formatValue(root.pressurePa, 1); color: root.cyan; font.pixelSize: 18; font.bold: true; elide: Text.ElideRight }
                                    Text { text: "Pa"; color: root.muted; font.pixelSize: 10 }
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 60
                            radius: 12
                            color: "#242a35"
                            border.color: "#384355"
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 11
                                Text { text: "VOLUME"; color: root.muted; font.pixelSize: 9; font.bold: true; Layout.alignment: Qt.AlignVCenter }
                                Item { Layout.fillWidth: true }
                                Text { text: root.formatValue(root.volumeM3, 4) + " m³"; color: root.ink; font.pixelSize: 17; font.bold: true; Layout.alignment: Qt.AlignVCenter }
                            }
                        }

                        Text {
                            text: "ENERGY BALANCE"
                            color: root.muted
                            font.pixelSize: 10
                            font.bold: true
                            font.letterSpacing: 1.4
                            topPadding: 5
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 7
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 58
                                radius: 11
                                color: "#252b35"
                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 9
                                    spacing: 3
                                    Text { text: "Q"; color: root.accent; font.bold: true; font.pixelSize: 12 }
                                    Text { text: root.formatSigned(root.heatTransferredJ, 1); color: root.ink; font.bold: true; font.pixelSize: 13 }
                                    Text { text: "heat · J"; color: root.muted; font.pixelSize: 9 }
                                }
                            }
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 58
                                radius: 11
                                color: "#252b35"
                                Column {
                                    anchors.fill: parent
                                    anchors.margins: 9
                                    spacing: 3
                                    Text { text: "W"; color: root.cyan; font.bold: true; font.pixelSize: 12 }
                                    Text { text: root.formatSigned(root.workJ, 1); color: root.ink; font.bold: true; font.pixelSize: 13 }
                                    Text { text: "work · J"; color: root.muted; font.pixelSize: 9 }
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 58
                            radius: 11
                            color: "#252b35"
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 9
                                Text { text: "U"; color: "#c995ff"; font.bold: true; font.pixelSize: 12 }
                                Item { Layout.fillWidth: true }
                                Text { text: root.formatSigned(root.internalEnergyJ, 1) + " J"; color: root.ink; font.bold: true; font.pixelSize: 14 }
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.topMargin: 4
                            Text {
                                text: "P–V HISTORY"
                                color: root.muted
                                font.pixelSize: 10
                                font.bold: true
                                font.letterSpacing: 1.4
                            }
                            Item { Layout.fillWidth: true }
                            Text { text: (root.pressureHistory || []).length + " pts"; color: root.muted; font.pixelSize: 10 }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.minimumHeight: 170
                            Layout.preferredHeight: 210
                            radius: 12
                            color: "#111720"
                            border.color: root.line

                            Canvas {
                                id: pvCanvas
                                anchors.fill: parent
                                anchors.margins: 8

                                onPaint: {
                                    var ctx = getContext("2d")
                                    ctx.clearRect(0, 0, width, height)

                                    var left = 28
                                    var right = 8
                                    var top = 10
                                    var bottom = 24
                                    var plotWidth = Math.max(1, width - left - right)
                                    var plotHeight = Math.max(1, height - top - bottom)
                                    var pressures = root.pressureHistory || []
                                    var volumes = root.volumeHistory || []
                                    var points = []
                                    var minimumV = Number.POSITIVE_INFINITY
                                    var maximumV = Number.NEGATIVE_INFINITY
                                    var minimumP = Number.POSITIVE_INFINITY
                                    var maximumP = Number.NEGATIVE_INFINITY

                                    for (var i = 0; i < Math.min(pressures.length, volumes.length); ++i) {
                                        var v = Number(volumes[i])
                                        var p = Number(pressures[i])
                                        if (isFinite(v) && isFinite(p)) {
                                            points.push({ v: v, p: p })
                                            minimumV = Math.min(minimumV, v)
                                            maximumV = Math.max(maximumV, v)
                                            minimumP = Math.min(minimumP, p)
                                            maximumP = Math.max(maximumP, p)
                                        }
                                    }

                                    if (points.length === 0) {
                                        points.push({ v: root.volumeM3, p: root.pressurePa })
                                        minimumV = maximumV = root.volumeM3
                                        minimumP = maximumP = root.pressurePa
                                    }

                                    var vPad = Math.max(Math.abs(maximumV) * 0.12, Math.abs(maximumV - minimumV) * 0.12, 0.000001)
                                    var pPad = Math.max(Math.abs(maximumP) * 0.12, Math.abs(maximumP - minimumP) * 0.12, 0.001)
                                    minimumV -= vPad
                                    maximumV += vPad
                                    minimumP -= pPad
                                    maximumP += pPad

                                    function pointX(value) { return left + (value - minimumV) / (maximumV - minimumV) * plotWidth }
                                    function pointY(value) { return top + (1 - (value - minimumP) / (maximumP - minimumP)) * plotHeight }

                                    ctx.strokeStyle = "#263243"
                                    ctx.lineWidth = 1
                                    for (var g = 0; g < 4; ++g) {
                                        var gx = left + plotWidth * g / 3
                                        var gy = top + plotHeight * g / 3
                                        ctx.beginPath(); ctx.moveTo(gx, top); ctx.lineTo(gx, top + plotHeight); ctx.stroke()
                                        ctx.beginPath(); ctx.moveTo(left, gy); ctx.lineTo(left + plotWidth, gy); ctx.stroke()
                                    }

                                    ctx.strokeStyle = "#59677a"
                                    ctx.beginPath(); ctx.moveTo(left, top); ctx.lineTo(left, top + plotHeight); ctx.lineTo(left + plotWidth, top + plotHeight); ctx.stroke()
                                    ctx.fillStyle = "#8490a3"
                                    ctx.font = "10px Segoe UI"
                                    ctx.fillText("P", 5, top + 4)
                                    ctx.fillText("V", width - 12, height - 5)

                                    if (points.length > 1) {
                                        ctx.beginPath()
                                        ctx.strokeStyle = "#62d8dc"
                                        ctx.lineWidth = 2
                                        ctx.moveTo(pointX(points[0].v), pointY(points[0].p))
                                        for (var j = 1; j < points.length; ++j)
                                            ctx.lineTo(pointX(points[j].v), pointY(points[j].p))
                                        ctx.stroke()
                                    }

                                    var currentX = pointX(root.volumeM3)
                                    var currentY = pointY(root.pressurePa)
                                    ctx.beginPath()
                                    ctx.fillStyle = "#ffb45c"
                                    ctx.arc(currentX, currentY, 4, 0, Math.PI * 2)
                                    ctx.fill()
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Connections {
        target: root.simulation
        ignoreUnknownSignals: true
        function onPressureChanged() { pvCanvas.requestPaint() }
        function onVolumeChanged() { pvCanvas.requestPaint() }
        function onPressureHistoryChanged() { pvCanvas.requestPaint() }
        function onVolumeHistoryChanged() { pvCanvas.requestPaint() }
    }

    Timer {
        interval: 250
        repeat: true
        running: root.simulationRunning
        onTriggered: pvCanvas.requestPaint()
    }
}

