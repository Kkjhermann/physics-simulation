#include "wavesimulation.h"
#include <cmath>
#include <algorithm>

WaveSimulation::WaveSimulation(QObject *parent)
    : QObject(parent),
    m_current(m_width * m_height, 0.0),
    m_previous(m_width * m_height, 0.0),
    m_velocityMap(m_width * m_height, 1.0)
{
    connect(&m_timer, &QTimer::timeout, this, &WaveSimulation::step);

    // Preserve the existing refraction zone while keeping every access in bounds.
    for (int y = 30; y < 70; y++)
    {
        for (int x = 40; x < 90; x++)
        {
            if (x >= 0 && x < m_width && y >= 0 && y < m_height)
                m_velocityMap[idx(x, y)] = 0.4; // eau plus lente
        }
    }
}

double WaveSimulation::get(int index) const
{
    if (index < 0 || index >= m_current.size())
        return 0.0;

    return m_current[index];
}
void WaveSimulation::setAmplitude(double v)
{
    if (!std::isfinite(v))
        return;

    v = std::clamp(v, 0.0, 20.0);
    if (m_amplitude == v)
        return;

    m_amplitude = v;
    emit amplitudeChanged();
}

void WaveSimulation::setFrequency(double v)
{
    if (!std::isfinite(v))
        return;

    v = std::clamp(v, 0.01, 2.0);
    if (m_frequency == v)
        return;

    m_frequency = v;
    emit frequencyChanged();
}

void WaveSimulation::setDamping(double v)
{
    if (!std::isfinite(v))
        return;

    v = std::clamp(v, 0.8, 1.0);
    if (m_damping == v)
        return;

    m_damping = v;
    emit dampingChanged();
}

void WaveSimulation::start()
{
    if (m_timer.isActive()) {
        if (!m_running) {
            m_running = true;
            emit runningChanged();
        }
        return;
    }

    m_timer.start(16);
    if (!m_running) {
        m_running = true;
        emit runningChanged();
    }
}

void WaveSimulation::stop()
{
    const bool wasRunning = m_running || m_timer.isActive();
    m_timer.stop();
    m_running = false;
    if (wasRunning)
        emit runningChanged();
}

void WaveSimulation::addSource(int x, int y)
{
    x = std::clamp(x, 0, m_width - 1);
    y = std::clamp(y, 0, m_height - 1);

    if (sourceTooClose(x, y))
        return;

    m_sources.push_back({x, y});
    emit sourcesChanged();
}

int WaveSimulation::sourceCount() const
{
    return m_sources.size();
}

int WaveSimulation::sourceX(int index) const
{
    if (index < 0 || index >= m_sources.size())
        return -1;

    return m_sources.at(index).x;
}

int WaveSimulation::sourceY(int index) const
{
    if (index < 0 || index >= m_sources.size())
        return -1;

    return m_sources.at(index).y;
}

void WaveSimulation::moveSource(int index, int x, int y)
{
    if (index < 0 || index >= m_sources.size())
        return;

    x = std::clamp(x, 0, m_width - 1);
    y = std::clamp(y, 0, m_height - 1);

    if (sourceTooClose(x, y, index))
        return;

    Source &source = m_sources[index];
    if (source.x == x && source.y == y)
        return;

    source.x = x;
    source.y = y;
    emit sourcesChanged();
}

bool WaveSimulation::sourceTooClose(int x, int y, int ignoredIndex) const
{
    constexpr int minimumDistanceSquared = 4;
    for (int i = 0; i < m_sources.size(); ++i) {
        if (i == ignoredIndex)
            continue;

        const int dx = m_sources.at(i).x - x;
        const int dy = m_sources.at(i).y - y;
        if (dx * dx + dy * dy <= minimumDistanceSquared)
            return true;
    }

    return false;
}

void WaveSimulation::clearSources()
{
    if (m_sources.isEmpty())
        return;

    m_sources.clear();
    emit sourcesChanged();
}

void WaveSimulation::reset()
{
    stop();

    std::fill(m_current.begin(), m_current.end(), 0.0);
    std::fill(m_previous.begin(), m_previous.end(), 0.0);

    const bool hadSources = !m_sources.isEmpty();
    m_sources.clear();
    m_time = 0.0;

    emit dataChanged();
    if (hadSources)
        emit sourcesChanged();
}

void WaveSimulation::step()
{
    QVector<double> next(m_current.size(), 0.0);

    m_time += 0.1;

    // A clamped neighbour implements a zero-normal-gradient (reflecting) wall.
    // It also lets the same update run on the complete grid, including borders.
    constexpr double propagationFactor = 0.22;
    constexpr double maximumFieldMagnitude = 80.0;
    for (int y = 0; y < m_height; ++y) {
        for (int x = 0; x < m_width; ++x) {
            const int i = idx(x, y);
            const int left = idx(x > 0 ? x - 1 : x, y);
            const int right = idx(x + 1 < m_width ? x + 1 : x, y);
            const int above = idx(x, y > 0 ? y - 1 : y);
            const int below = idx(x, y + 1 < m_height ? y + 1 : y);

            const double laplacian =
                m_current.at(left) + m_current.at(right)
                + m_current.at(above) + m_current.at(below)
                - 4.0 * m_current.at(i);

            double value = (2.0 * m_current.at(i) - m_previous.at(i)
                            + laplacian * m_velocityMap.at(i) * propagationFactor)
                           * m_damping;
            if (!std::isfinite(value))
                value = 0.0;
            next[i] = std::clamp(value, -maximumFieldMagnitude, maximumFieldMagnitude);
        }
    }

    // Keep source forcing bounded; the global damping then dissipates its energy.
    const double sourceForce = 0.35 * m_amplitude
                               * std::sin(m_time * m_frequency * 18.0);
    for (const auto &s : m_sources)
    {
        int i = idx(s.x, s.y);

        next[i] = std::clamp(next.at(i) + sourceForce,
                             -maximumFieldMagnitude, maximumFieldMagnitude);
    }

    m_previous = m_current;
    m_current = next;

    emit dataChanged();
}
