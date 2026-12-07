#pragma once

#include <QObject>
#include <QVector>
#include <QTimer>
#include <QPoint>

class WaveSimulation : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double amplitude READ amplitude WRITE setAmplitude NOTIFY amplitudeChanged)
    Q_PROPERTY(double frequency READ frequency WRITE setFrequency NOTIFY frequencyChanged)
    Q_PROPERTY(double damping READ damping WRITE setDamping NOTIFY dampingChanged)
    Q_PROPERTY(bool running READ running NOTIFY runningChanged)

    Q_PROPERTY(int width READ width CONSTANT)
    Q_PROPERTY(int height READ height CONSTANT)

public:
    explicit WaveSimulation(QObject *parent = nullptr);

    Q_INVOKABLE double get(int index) const;

    Q_INVOKABLE void start();
    Q_INVOKABLE void stop();

    Q_INVOKABLE void addSource(int x, int y);
    Q_INVOKABLE int sourceCount() const;
    Q_INVOKABLE int sourceX(int index) const;
    Q_INVOKABLE int sourceY(int index) const;
    Q_INVOKABLE void moveSource(int index, int x, int y);
    Q_INVOKABLE void clearSources();
    Q_INVOKABLE void reset();

    double amplitude() const { return m_amplitude; }
    double frequency() const { return m_frequency; }
    double damping() const { return m_damping; }
    bool running() const { return m_running; }

    void setAmplitude(double v);
    void setFrequency(double v);
    void setDamping(double v);

    int width() const { return m_width; }
    int height() const { return m_height; }

signals:
    void dataChanged();
    void amplitudeChanged();
    void frequencyChanged();
    void dampingChanged();
    void sourcesChanged();
    void runningChanged();

private slots:
    void step();

private:
    inline int idx(int x, int y) const { return y * m_width + x; }
    bool sourceTooClose(int x, int y, int ignoredIndex = -1) const;

private:
    int m_width = 120;
    int m_height = 80;

    double m_amplitude = 6.0;
    double m_frequency = 0.12;
    double m_damping = 0.985;

    double m_time = 0.0;
    bool m_running = false;

    QVector<double> m_current;
    QVector<double> m_previous;
    QVector<double> m_velocityMap;

    struct Source {
        int x;
        int y;
    };

    QVector<Source> m_sources;

    QTimer m_timer;
};
