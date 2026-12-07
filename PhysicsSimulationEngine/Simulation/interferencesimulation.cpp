#include "interferencesimulation.h"
#include <algorithm>
#include <cmath>

InterferenceSimulation::InterferenceSimulation(QObject *parent)
    : QObject(parent),
    m_field(m_width * m_height, 0.0)
{
    connect(&m_timer, &QTimer::timeout, this, &InterferenceSimulation::step);
}

double InterferenceSimulation::get(int index) const
{
    if (index < 0 || index >= m_field.size())
        return 0.0;

    return m_field[index];
}

void InterferenceSimulation::setWavelength(double v)
{
    if (!std::isfinite(v))
        v = m_wavelength;

    if (!std::isfinite(v))
        v = 10.0;

    v = std::clamp(v, 0.1, 10000.0);
    if (m_wavelength == v)
        return;

    m_wavelength = v;
    emit wavelengthChanged();
}

void InterferenceSimulation::setSpeed(double v)
{
    if (!std::isfinite(v))
        v = m_speed;

    if (!std::isfinite(v))
        v = 1.0;

    v = std::clamp(v, 0.0, 10000.0);
    if (m_speed == v)
        return;

    m_speed = v;
    emit speedChanged();
}

void InterferenceSimulation::addSource(int x, int y)
{
    if (x < 0 || y < 0 || x >= m_width || y >= m_height)
        return;

    m_sources.push_back({x, y});
}

void InterferenceSimulation::clearSources()
{
    m_sources.clear();
    m_field.fill(0.0);
    emit dataChanged();
}

void InterferenceSimulation::start()
{
    if (m_running)
        return;

    m_running = true;
    m_timer.start(16); // ~60 FPS
    emit runningChanged();
}

void InterferenceSimulation::stop()
{
    if (!m_running)
        return;

    m_timer.stop();
    m_running = false;
    emit runningChanged();
}
void InterferenceSimulation::step()
{
    if (m_sources.isEmpty())
        return;

    m_time += 0.1;

    double k = 2.0 * M_PI / m_wavelength;
    double omega = m_speed; // vitesse temporelle

    for (int y = 0; y < m_height; y++)
    {
        for (int x = 0; x < m_width; x++)
        {
            double value = 0.0;

            for (const auto &s : m_sources)
            {
                double dx = x - s.x;
                double dy = y - s.y;

                double dist = std::sqrt(dx * dx + dy * dy);

                // ?? onde vivante
                value += std::sin(k * dist - omega * m_time);
            }

            m_field[idx(x, y)] = value;
        }
    }

    emit dataChanged();
}
