#pragma once

#include <QObject>
#include <QVector>
#include <QTimer>

class InterferenceSimulation : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int width READ width CONSTANT)
    Q_PROPERTY(int height READ height CONSTANT)

    Q_PROPERTY(double wavelength READ wavelength WRITE setWavelength NOTIFY wavelengthChanged)
    Q_PROPERTY(double speed READ speed WRITE setSpeed NOTIFY speedChanged)
    Q_PROPERTY(bool running READ running NOTIFY runningChanged)

public:
    explicit InterferenceSimulation(QObject *parent = nullptr);

    Q_INVOKABLE double get(int index) const;

    Q_INVOKABLE void addSource(int x, int y);
    Q_INVOKABLE void clearSources();

    Q_INVOKABLE void start();
    Q_INVOKABLE void stop();

    int width() const { return m_width; }
    int height() const { return m_height; }

    double wavelength() const { return m_wavelength; }
    void setWavelength(double v);

    double speed() const { return m_speed; }
    void setSpeed(double v);

    bool running() const { return m_running; }

signals:
    void dataChanged();
    void wavelengthChanged();
    void speedChanged();
    void runningChanged();

private slots:
    void step(); // ?? temps r�el

private:
    inline int idx(int x, int y) const { return y * m_width + x; }

private:
    int m_width = 200;
    int m_height = 120;

    double m_wavelength = 10.0;
    double m_speed = 1.0;

    double m_time = 0.0;

    struct Source {
        int x;
        int y;
    };

    QVector<Source> m_sources;
    QVector<double> m_field;

    QTimer m_timer;
    bool m_running = false;
};
