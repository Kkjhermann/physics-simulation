#pragma once

#include <QObject>
#include <QTimer>
#include <QVariantList>
#include <QVector>

class ThermodynamicSimulation : public QObject
{
    Q_OBJECT

    Q_PROPERTY(double roomWidth READ roomWidth WRITE setRoomWidth NOTIFY parametersChanged)
    Q_PROPERTY(double roomDepth READ roomDepth WRITE setRoomDepth NOTIFY parametersChanged)
    Q_PROPERTY(double initialTemperature READ initialTemperature WRITE setInitialTemperature NOTIFY parametersChanged)
    Q_PROPERTY(double outsideTemperature READ outsideTemperature WRITE setOutsideTemperature NOTIFY parametersChanged)
    Q_PROPERTY(double sourceTemperature READ sourceTemperature WRITE setSourceTemperature NOTIFY parametersChanged)
    Q_PROPERTY(double sourceX READ sourceX WRITE setSourceX NOTIFY parametersChanged)
    Q_PROPERTY(double sourceY READ sourceY WRITE setSourceY NOTIFY parametersChanged)
    Q_PROPERTY(double sourceRadius READ sourceRadius WRITE setSourceRadius NOTIFY parametersChanged)
    Q_PROPERTY(double thermalDiffusivity READ thermalDiffusivity WRITE setThermalDiffusivity NOTIFY parametersChanged)
    Q_PROPERTY(double wallExchangeRate READ wallExchangeRate WRITE setWallExchangeRate NOTIFY parametersChanged)
    Q_PROPERTY(double simulationSpeed READ simulationSpeed WRITE setSimulationSpeed NOTIFY parametersChanged)
    Q_PROPERTY(bool sourceEnabled READ sourceEnabled WRITE setSourceEnabled NOTIFY parametersChanged)

    Q_PROPERTY(int gridColumns READ gridColumns CONSTANT)
    Q_PROPERTY(int gridRows READ gridRows CONSTANT)
    Q_PROPERTY(QVariantList temperatures READ temperatures NOTIFY fieldChanged)
    Q_PROPERTY(double minTemperature READ minTemperature NOTIFY fieldChanged)
    Q_PROPERTY(double maxTemperature READ maxTemperature NOTIFY fieldChanged)
    Q_PROPERTY(double averageTemperature READ averageTemperature NOTIFY fieldChanged)
    Q_PROPERTY(double time READ time NOTIFY timeChanged)
    Q_PROPERTY(bool running READ running NOTIFY runningChanged)

public:
    explicit ThermodynamicSimulation(QObject *parent = nullptr);

    double roomWidth() const { return m_roomWidth; }
    double roomDepth() const { return m_roomDepth; }
    double initialTemperature() const { return m_initialTemperature; }
    double outsideTemperature() const { return m_outsideTemperature; }
    double sourceTemperature() const { return m_sourceTemperature; }
    double sourceX() const { return m_sourceX; }
    double sourceY() const { return m_sourceY; }
    double sourceRadius() const { return m_sourceRadius; }
    double thermalDiffusivity() const { return m_thermalDiffusivity; }
    double wallExchangeRate() const { return m_wallExchangeRate; }
    double simulationSpeed() const { return m_simulationSpeed; }
    bool sourceEnabled() const { return m_sourceEnabled; }

    int gridColumns() const { return GridColumns; }
    int gridRows() const { return GridRows; }
    QVariantList temperatures() const { return m_temperatures; }
    double minTemperature() const { return m_minTemperature; }
    double maxTemperature() const { return m_maxTemperature; }
    double averageTemperature() const { return m_averageTemperature; }
    double time() const { return m_time; }
    bool running() const { return m_running; }

    void setRoomWidth(double value);
    void setRoomDepth(double value);
    void setInitialTemperature(double value);
    void setOutsideTemperature(double value);
    void setSourceTemperature(double value);
    void setSourceX(double value);
    void setSourceY(double value);
    void setSourceRadius(double value);
    void setThermalDiffusivity(double value);
    void setWallExchangeRate(double value);
    void setSimulationSpeed(double value);
    void setSourceEnabled(bool enabled);

    Q_INVOKABLE double temperatureAt(double x, double y) const;

public slots:
    void start();
    void stop();
    void reset();
    void setSourcePosition(double x, double y);

signals:
    void parametersChanged();
    void fieldChanged();
    void timeChanged();
    void runningChanged();

private slots:
    void step();

private:
    static constexpr int GridColumns = 48;
    static constexpr int GridRows = 32;
    static constexpr double FrameSeconds = 0.033;

    static double bounded(double value, double minimum, double maximum, double fallback);
    double stableSubstep() const;
    void applySourcePatch(QVector<double> &field) const;
    void updateStatistics();

    QTimer m_timer;

    double m_roomWidth = 6.0;
    double m_roomDepth = 4.0;
    double m_initialTemperature = 20.0;
    double m_outsideTemperature = 10.0;
    double m_sourceTemperature = 45.0;
    double m_sourceX = 0.25;
    double m_sourceY = 0.5;
    double m_sourceRadius = 0.35;
    double m_thermalDiffusivity = 0.015;
    double m_wallExchangeRate = 0.0;
    double m_simulationSpeed = 60.0;
    bool m_sourceEnabled = true;

    QVector<double> m_current;
    QVector<double> m_next;
    QVariantList m_temperatures;
    double m_minTemperature = 20.0;
    double m_maxTemperature = 20.0;
    double m_averageTemperature = 20.0;
    double m_time = 0.0;
    bool m_running = false;
};
