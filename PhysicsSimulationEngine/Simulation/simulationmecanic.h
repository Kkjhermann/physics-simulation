#ifndef SIMULATIONMECANIC_H
#define SIMULATIONMECANIC_H

#include <QObject>
#include <QTimer>

class SimulationMecanic : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double length READ length WRITE setLength NOTIFY lengthChanged)
    Q_PROPERTY(double angle READ angle WRITE setAngle NOTIFY angleChanged)
    Q_PROPERTY(double mass READ mass WRITE setMass NOTIFY massChanged)
    Q_PROPERTY(double gravity READ gravity WRITE setGravity NOTIFY gravityChanged)
    Q_PROPERTY(double damping READ damping WRITE setDamping NOTIFY dampingChanged)
    Q_PROPERTY(double angularVelocity READ angularVelocity WRITE setAngularVelocity NOTIFY angularVelocityChanged)
    Q_PROPERTY(bool running READ running NOTIFY runningChanged)

    Q_PROPERTY(double weight READ weight NOTIFY forcesChanged)
    Q_PROPERTY(double tension READ tension NOTIFY forcesChanged)
    Q_PROPERTY(double tangentialForce READ tangentialForce NOTIFY forcesChanged)
    Q_PROPERTY(double dampingForce READ dampingForce NOTIFY forcesChanged)

public:
    explicit SimulationMecanic(QObject *parent = nullptr);

    /*
        Getters
    */
    double length() const;
    double angle() const;
    double mass() const;
    double gravity() const;
    double damping() const;
    double angularVelocity() const;
    bool running() const;

    double weight() const;
    double tension() const;
    double tangentialForce() const;
    double dampingForce() const;

    /*
        Setters
    */
    void setLength(double value);
    void setAngle(double value);
    void setMass(double value);
    void setGravity(double value);
    void setDamping(double value);
    void setAngularVelocity(double value);
private slots:
    void updatePendulumPhysics();
public slots:
    void start();
    void stop();


signals:
    void lengthChanged();
    void angleChanged();
    void massChanged();
    void gravityChanged();
    void dampingChanged();
    void angularVelocityChanged();
    void runningChanged();
    void forcesChanged();

private:
    double m_length = 200.0;
    double m_angle = 30.0;
    double m_mass = 5.0;
    double m_gravity = 9.81;
    double m_damping = 0.05;
    double m_angularVelocity = 0.0;

    bool m_running = false;

    double m_weight = 0.0;
    double m_tension = 0.0;
    double m_tangentialForce = 0.0;
    double m_dampingForce = 0.0;

    QTimer m_timer;
};

#endif // SIMULATIONMECANIC_H
