#pragma once

#include <QObject>
#include <QTimer>
#include <cmath>

class SpringSimulation : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double mass READ mass WRITE setMass NOTIFY massChanged)
    Q_PROPERTY(double stiffness READ stiffness WRITE setStiffness NOTIFY stiffnessChanged)
    Q_PROPERTY(double damping READ damping WRITE setDamping NOTIFY dampingChanged)
    Q_PROPERTY(double gravity READ gravity WRITE setGravity NOTIFY gravityChanged)
    Q_PROPERTY(double restLength READ restLength WRITE setRestLength NOTIFY restLengthChanged)

    Q_PROPERTY(double position READ position WRITE setPosition NOTIFY positionChanged)
    Q_PROPERTY(double velocity READ velocity NOTIFY velocityChanged)

    Q_PROPERTY(double springForce READ springForce NOTIFY forcesChanged)
    Q_PROPERTY(double weightForce READ weightForce NOTIFY forcesChanged)
    Q_PROPERTY(double dampingForce READ dampingForce NOTIFY forcesChanged)

    Q_PROPERTY(bool running READ running NOTIFY runningChanged)

public:
    explicit SpringSimulation(QObject *parent = nullptr);

    // SI parameters and forces; position/length/velocity stay in pixels and px/s.
    // Renderer/UI scale: 100 px = 1 m.
    double mass() const { return m_mass; }
    double stiffness() const { return m_stiffness; }
    double damping() const { return m_damping; }
    double gravity() const { return m_gravity; }
    double restLength() const { return m_restLength; }

    double position() const { return m_position; }
    double velocity() const { return m_velocity; }

    double springForce() const { return m_lastSpringForce; }
    double weightForce() const
    {
        const double force = m_mass * m_gravity;
        return std::isfinite(force) ? force : 0.0;
    }
    double dampingForce() const { return m_lastDampingForce; }

    bool running() const { return m_running; }

    void setMass(double v);
    void setStiffness(double v);
    void setDamping(double v);
    void setGravity(double v);
    void setRestLength(double v);
    void setPosition(double v);

public slots:
    void start();
    void stop();
    void reset();
    // Applies mechanical impulse in N*s; default gives -50 px/s at the default mass.
    void impulse(double impulseNs = -2.5);

signals:
    void massChanged();
    void stiffnessChanged();
    void dampingChanged();
    void gravityChanged();
    void restLengthChanged();

    void positionChanged();
    void velocityChanged();
    void forcesChanged();

    void runningChanged();

private slots:
    void updateSimulation();

private:
    void recalculateForces();

    QTimer m_timer;

    double m_mass = 5.0;
    double m_stiffness = 15.0;
    double m_damping = 1.0;
    double m_gravity = 9.81;
    double m_restLength = 200.0;

    double m_position = 250.0;
    double m_velocity = 0.0;
    double m_acceleration = 0.0;

    double m_lastSpringForce = 0.0;
    double m_lastDampingForce = 0.0;

    bool m_running = false;
};
