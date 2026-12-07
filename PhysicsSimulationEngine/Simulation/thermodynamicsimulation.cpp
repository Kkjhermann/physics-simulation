#include "thermodynamicsimulation.h"

#include <QtGlobal>

#include <algorithm>
#include <cmath>
#include <limits>

namespace {
constexpr double MinimumRoomSize = 3.0;
constexpr double MaximumRoomSize = 12.0;
constexpr double MinimumTemperature = -20.0;
constexpr double MaximumTemperature = 60.0;
constexpr double MinimumSourceRadius = 0.15;
constexpr double MaximumSourceRadius = 1.0;
constexpr double MinimumDiffusivity = 0.00001;
constexpr double MaximumDiffusivity = 0.05;
constexpr double MaximumWallExchangeRate = 0.02;
constexpr double MinimumSimulationSpeed = 1.0;
constexpr double MaximumSimulationSpeed = 120.0;
}

ThermodynamicSimulation::ThermodynamicSimulation(QObject *parent)
    : QObject(parent),
      m_current(GridColumns * GridRows, m_initialTemperature),
      m_next(GridColumns * GridRows, m_initialTemperature)
{
    m_timer.setInterval(33);
    connect(&m_timer, &QTimer::timeout, this, &ThermodynamicSimulation::step);

    updateStatistics();
}

double ThermodynamicSimulation::bounded(double value,
                                        double minimum,
                                        double maximum,
                                        double fallback)
{
    if (!std::isfinite(value))
        return fallback;

    return std::clamp(value, minimum, maximum);
}

void ThermodynamicSimulation::setRoomWidth(double value)
{
    const double next = bounded(value, MinimumRoomSize, MaximumRoomSize, m_roomWidth);
    if (next == m_roomWidth)
        return;

    m_roomWidth = next;
    emit parametersChanged();
    // Geometry changes alter dx/dy, so restart from the uniform initial field.
    reset();
}

void ThermodynamicSimulation::setRoomDepth(double value)
{
    const double next = bounded(value, MinimumRoomSize, MaximumRoomSize, m_roomDepth);
    if (next == m_roomDepth)
        return;

    m_roomDepth = next;
    emit parametersChanged();
    // Geometry changes alter dx/dy, so restart from the uniform initial field.
    reset();
}

void ThermodynamicSimulation::setInitialTemperature(double value)
{
    const double next = bounded(value, MinimumTemperature, MaximumTemperature,
                                m_initialTemperature);
    if (next == m_initialTemperature)
        return;

    m_initialTemperature = next;
    emit parametersChanged();
    // A new initial temperature is an initial-condition change, not a live heat source.
    reset();
}

void ThermodynamicSimulation::setOutsideTemperature(double value)
{
    const double next = bounded(value, MinimumTemperature, MaximumTemperature,
                                m_outsideTemperature);
    if (next == m_outsideTemperature)
        return;

    m_outsideTemperature = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourceTemperature(double value)
{
    const double next = bounded(value, MinimumTemperature, MaximumTemperature,
                                m_sourceTemperature);
    if (next == m_sourceTemperature)
        return;

    m_sourceTemperature = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourceX(double value)
{
    const double next = bounded(value, 0.0, 1.0, m_sourceX);
    if (next == m_sourceX)
        return;

    m_sourceX = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourceY(double value)
{
    const double next = bounded(value, 0.0, 1.0, m_sourceY);
    if (next == m_sourceY)
        return;

    m_sourceY = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourceRadius(double value)
{
    const double next = bounded(value, MinimumSourceRadius, MaximumSourceRadius,
                                m_sourceRadius);
    if (next == m_sourceRadius)
        return;

    m_sourceRadius = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setThermalDiffusivity(double value)
{
    const double next = bounded(value, MinimumDiffusivity, MaximumDiffusivity,
                                m_thermalDiffusivity);
    if (next == m_thermalDiffusivity)
        return;

    m_thermalDiffusivity = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setWallExchangeRate(double value)
{
    const double next = bounded(value, 0.0, MaximumWallExchangeRate,
                                m_wallExchangeRate);
    if (next == m_wallExchangeRate)
        return;

    m_wallExchangeRate = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSimulationSpeed(double value)
{
    const double next = bounded(value, MinimumSimulationSpeed, MaximumSimulationSpeed,
                                m_simulationSpeed);
    if (next == m_simulationSpeed)
        return;

    m_simulationSpeed = next;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourceEnabled(bool enabled)
{
    if (enabled == m_sourceEnabled)
        return;

    m_sourceEnabled = enabled;
    emit parametersChanged();
}

void ThermodynamicSimulation::setSourcePosition(double x, double y)
{
    if (!std::isfinite(x) || !std::isfinite(y))
        return;

    const double nextX = std::clamp(x, 0.0, 1.0);
    const double nextY = std::clamp(y, 0.0, 1.0);
    if (nextX == m_sourceX && nextY == m_sourceY)
        return;

    m_sourceX = nextX;
    m_sourceY = nextY;
    emit parametersChanged();
}

void ThermodynamicSimulation::start()
{
    if (!m_running) {
        m_running = true;
        emit runningChanged();
    }

    m_timer.start();
}

void ThermodynamicSimulation::stop()
{
    m_timer.stop();

    if (m_running) {
        m_running = false;
        emit runningChanged();
    }
}

void ThermodynamicSimulation::reset()
{
    stop();

    m_current.fill(m_initialTemperature);
    m_next.fill(m_initialTemperature);
    m_time = 0.0;
    updateStatistics();

    emit fieldChanged();
    emit timeChanged();
}

double ThermodynamicSimulation::stableSubstep() const
{
    const double dx = m_roomWidth / static_cast<double>(GridColumns);
    const double dy = m_roomDepth / static_cast<double>(GridRows);
    const double denominator = 2.0 * m_thermalDiffusivity
                               * (1.0 / (dx * dx) + 1.0 / (dy * dy))
                               + 2.0 * m_wallExchangeRate;

    if (!std::isfinite(denominator) || denominator <= 0.0)
        return FrameSeconds * m_simulationSpeed;

    // The factor leaves a safety margin while keeping the explicit scheme light.
    return 0.9 / denominator;
}

void ThermodynamicSimulation::applySourcePatch(QVector<double> &field) const
{
    if (!m_sourceEnabled)
        return;

    const double radiusSquared = m_sourceRadius * m_sourceRadius;
    bool hasSourceCell = false;
    int nearestColumn = 0;
    int nearestRow = 0;
    double nearestDistanceSquared = std::numeric_limits<double>::max();

    for (int row = 0; row < GridRows; ++row) {
        const double normalizedY = (static_cast<double>(row) + 0.5)
                                   / static_cast<double>(GridRows);
        const double yDistance = (normalizedY - m_sourceY) * m_roomDepth;

        for (int column = 0; column < GridColumns; ++column) {
            const double normalizedX = (static_cast<double>(column) + 0.5)
                                       / static_cast<double>(GridColumns);
            const double xDistance = (normalizedX - m_sourceX) * m_roomWidth;
            const double distanceSquared = xDistance * xDistance
                                           + yDistance * yDistance;
            const int index = row * GridColumns + column;

            if (distanceSquared < nearestDistanceSquared) {
                nearestDistanceSquared = distanceSquared;
                nearestColumn = column;
                nearestRow = row;
            }

            if (distanceSquared <= radiusSquared) {
                field[index] = m_sourceTemperature;
                hasSourceCell = true;
            }
        }
    }

    // Keep the thermostat effective even if a future grid/radius becomes tiny.
    if (!hasSourceCell)
        field[nearestRow * GridColumns + nearestColumn] = m_sourceTemperature;
}

void ThermodynamicSimulation::step()
{
    if (!m_running)
        return;

    // This is a pedagogical 2D conduction field: it intentionally excludes
    // CFD convection and vertical stratification rather than modelling airflow.
    const double frameDuration = FrameSeconds * m_simulationSpeed;
    const double maximumSubstep = stableSubstep();
    double remaining = frameDuration;

    while (remaining > 0.0) {
        const double dt = std::min(remaining, maximumSubstep);
        const double dx = m_roomWidth / static_cast<double>(GridColumns);
        const double dy = m_roomDepth / static_cast<double>(GridRows);
        const double inverseDxSquared = 1.0 / (dx * dx);
        const double inverseDySquared = 1.0 / (dy * dy);

        for (int row = 0; row < GridRows; ++row) {
            for (int column = 0; column < GridColumns; ++column) {
                const int index = row * GridColumns + column;
                const double temperature = m_current[index];
                double derivative = 0.0;

                if (column > 0)
                    derivative += m_thermalDiffusivity
                                  * (m_current[index - 1] - temperature)
                                  * inverseDxSquared;
                else
                    derivative += m_wallExchangeRate
                                  * (m_outsideTemperature - temperature);

                if (column + 1 < GridColumns)
                    derivative += m_thermalDiffusivity
                                  * (m_current[index + 1] - temperature)
                                  * inverseDxSquared;
                else
                    derivative += m_wallExchangeRate
                                  * (m_outsideTemperature - temperature);

                if (row > 0)
                    derivative += m_thermalDiffusivity
                                  * (m_current[index - GridColumns] - temperature)
                                  * inverseDySquared;
                else
                    derivative += m_wallExchangeRate
                                  * (m_outsideTemperature - temperature);

                if (row + 1 < GridRows)
                    derivative += m_thermalDiffusivity
                                  * (m_current[index + GridColumns] - temperature)
                                  * inverseDySquared;
                else
                    derivative += m_wallExchangeRate
                                  * (m_outsideTemperature - temperature);

                m_next[index] = temperature + dt * derivative;
            }
        }

        applySourcePatch(m_next);
        std::swap(m_current, m_next);
        remaining -= dt;
    }

    m_time += frameDuration;
    updateStatistics();
    emit fieldChanged();
    emit timeChanged();
}

void ThermodynamicSimulation::updateStatistics()
{
    m_temperatures.clear();
    m_temperatures.reserve(m_current.size());

    m_minTemperature = m_current.isEmpty() ? 0.0 : m_current.front();
    m_maxTemperature = m_minTemperature;
    double total = 0.0;

    for (const double temperature : m_current) {
        m_temperatures.append(temperature);
        m_minTemperature = std::min(m_minTemperature, temperature);
        m_maxTemperature = std::max(m_maxTemperature, temperature);
        total += temperature;
    }

    m_averageTemperature = m_current.isEmpty()
                               ? 0.0
                               : total / static_cast<double>(m_current.size());
}

double ThermodynamicSimulation::temperatureAt(double x, double y) const
{
    if (!std::isfinite(x) || !std::isfinite(y))
        return 0.0;

    const int column = std::clamp(static_cast<int>(x * GridColumns), 0, GridColumns - 1);
    const int row = std::clamp(static_cast<int>(y * GridRows), 0, GridRows - 1);
    return m_current[row * GridColumns + column];
}
