#include "SpringSimulation.h"

#include <algorithm>
#include <cmath>

namespace {
constexpr double kMinimumMassKg = 1.0e-9;
constexpr double kPixelsPerMetre = 100.0;
constexpr double kTimeStepSeconds = 0.016;

double finiteOrZero(double value)
{
    return std::isfinite(value) ? value : 0.0;
}
}

SpringSimulation::SpringSimulation(QObject *parent)
    : QObject(parent)
{
    connect(&m_timer, &QTimer::timeout,
            this, &SpringSimulation::updateSimulation);
    recalculateForces();
}

void SpringSimulation::setMass(double v)
{
    if (!std::isfinite(v))
        return;
    m_mass = std::max(kMinimumMassKg, v);
    emit massChanged();
    recalculateForces();
}

void SpringSimulation::setStiffness(double v)
{
    if (!std::isfinite(v))
        return;
    m_stiffness = std::max(0.0, v);
    emit stiffnessChanged();
    recalculateForces();
}

void SpringSimulation::setDamping(double v)
{
    if (!std::isfinite(v))
        return;
    m_damping = std::max(0.0, v);
    emit dampingChanged();
    recalculateForces();
}

void SpringSimulation::setGravity(double v)
{
    if (!std::isfinite(v))
        return;
    m_gravity = v;
    emit gravityChanged();
    recalculateForces();
}

void SpringSimulation::setRestLength(double v)
{
    if (!std::isfinite(v))
        return;
    m_restLength = std::max(0.0, v);
    emit restLengthChanged();
    recalculateForces();
}

void SpringSimulation::setPosition(double v)
{
    if (!std::isfinite(v))
        return;
    m_position = std::max(0.0, v);
    emit positionChanged();
    recalculateForces();
}

void SpringSimulation::start()
{
    if (m_running)
        return;

    m_running = true;
    m_timer.start(16);

    emit runningChanged();
}

void SpringSimulation::stop()
{
    m_running = false;
    m_timer.stop();

    emit runningChanged();
}

void SpringSimulation::reset()
{
    stop();

    m_position = 250.0;
    m_velocity = 0.0;
    m_acceleration = 0.0;
    recalculateForces();

    emit positionChanged();
    emit velocityChanged();
}

void SpringSimulation::impulse(double impulseNs)
{
    if (!std::isfinite(impulseNs))
        return;
    const double velocityChange = kPixelsPerMetre * impulseNs / m_mass;
    if (!std::isfinite(velocityChange) || !std::isfinite(m_velocity + velocityChange))
        return;
    m_velocity += velocityChange;
    emit velocityChanged();
    recalculateForces();
}

void SpringSimulation::recalculateForces()
{
    // Hooke and damping laws use SI metres/metres-per-second; API geometry remains px.
    m_lastSpringForce = finiteOrZero(-m_stiffness * ((m_position - m_restLength) / kPixelsPerMetre));
    m_lastDampingForce = finiteOrZero(-m_damping * (m_velocity / kPixelsPerMetre));
    emit forcesChanged();
}

void SpringSimulation::updateSimulation()
{
    m_lastSpringForce = finiteOrZero(-m_stiffness * ((m_position - m_restLength) / kPixelsPerMetre));
    m_lastDampingForce = finiteOrZero(-m_damping * (m_velocity / kPixelsPerMetre));
    const double weight = finiteOrZero(m_mass * m_gravity);
    const double totalForce = finiteOrZero(m_lastSpringForce + weight + m_lastDampingForce);
    const double acceleration = finiteOrZero(totalForce / m_mass * kPixelsPerMetre);

    // Semi-implicit Euler at the fixed 16 ms timer cadence.
    const double nextVelocity = m_velocity + acceleration * kTimeStepSeconds;
    const double nextPosition = m_position + nextVelocity * kTimeStepSeconds;
    if (std::isfinite(nextVelocity) && std::isfinite(nextPosition)) {
        m_acceleration = acceleration;
        m_velocity = nextPosition < 0.0 ? std::max(0.0, nextVelocity) : nextVelocity;
        m_position = std::max(0.0, nextPosition);
    }

    emit positionChanged();
    emit velocityChanged();
    // Exposed force properties describe the newly integrated current state.
    recalculateForces();
}
