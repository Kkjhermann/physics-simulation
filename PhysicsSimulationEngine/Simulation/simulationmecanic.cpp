#include "simulationmecanic.h"
#include <QDebug>

SimulationMecanic::SimulationMecanic(QObject *parent)
    : QObject(parent)
{
    connect(&m_timer,
            &QTimer::timeout,
            this,
            &SimulationMecanic::updatePendulumPhysics);
}

/*
    =========================
    GETTERS
    =========================
*/

double SimulationMecanic::length() const
{
    return m_length;
}

double SimulationMecanic::angle() const
{
    return m_angle;
}

double SimulationMecanic::mass() const
{
    return m_mass;
}

double SimulationMecanic::gravity() const
{
    return m_gravity;
}

double SimulationMecanic::damping() const
{
    return m_damping;
}

double SimulationMecanic::angularVelocity() const
{
    return m_angularVelocity;
}

bool SimulationMecanic::running() const
{
    return m_running;
}

double SimulationMecanic::weight() const{return m_weight;}
double SimulationMecanic::tension() const{return m_tension;}
double SimulationMecanic::tangentialForce() const{return m_tangentialForce;}
double SimulationMecanic::dampingForce() const{return m_dampingForce;}
/*
    =========================
    SETTERS
    =========================
*/

void SimulationMecanic::setLength(double value)
{
    if (m_length == value)
        return;

    m_length = value;
    emit lengthChanged();
}

void SimulationMecanic::setAngle(double value)
{
    if (m_angle == value)
        return;

    m_angle = value;
    emit angleChanged();
}

void SimulationMecanic::setMass(double value)
{
    if (m_mass == value)
        return;

    m_mass = value;
    emit massChanged();
}

void SimulationMecanic::setGravity(double value)
{
    if (m_gravity == value)
        return;

    m_gravity = value;
    emit gravityChanged();
}

void SimulationMecanic::setDamping(double value)
{
    if (m_damping == value)
        return;

    m_damping = value;
    emit dampingChanged();
}

void SimulationMecanic::setAngularVelocity(double value)
{
    if (m_angularVelocity == value)
        return;

    m_angularVelocity = value;
    emit angularVelocityChanged();
}

/*
    =========================
    START / STOP
    =========================
*/

void SimulationMecanic::start()
{
    if (m_running)
        return;

    m_running = true;
    emit runningChanged();

    m_timer.start(16); // 60 FPS
}

void SimulationMecanic::stop()
{
    if (!m_running)
        return;

    m_running = false;
    m_timer.stop();

    emit runningChanged();
}
void SimulationMecanic::updatePendulumPhysics()
{
    if (!m_running)
        return;

    const double dt = 0.016;

    double angleRad = qDegreesToRadians(m_angle);

    /*
        Convert pixels -> meters
    */
    double lengthMeters = m_length / 100.0;

    /*
        Forces
    */
    m_weight = m_mass * m_gravity;

    m_tangentialForce =
        -m_mass * m_gravity * std::sin(angleRad);

    m_dampingForce =
        -m_damping * m_angularVelocity;

    /*
        Angular acceleration
    */
    double angularAcceleration =
        (m_tangentialForce / (m_mass * lengthMeters))
        + m_dampingForce;

    m_angularVelocity += angularAcceleration * dt;
    angleRad += m_angularVelocity * dt;

    /*
        Tension
    */
    double tangentialSpeed =
        lengthMeters * m_angularVelocity;

    m_tension =
        m_weight * std::cos(angleRad)
        + m_mass * tangentialSpeed * tangentialSpeed / lengthMeters;

    m_angle = qRadiansToDegrees(angleRad);

    emit angleChanged();
    emit angularVelocityChanged();
    emit forcesChanged();
}
