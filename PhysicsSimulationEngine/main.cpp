#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

#include "Simulation/springsimulation.h"
#include "Simulation/interferencesimulation.h"
#include "Simulation/simulation.h"
#include "Simulation/simulationmecanic.h"
#include "Simulation/thermodynamicsimulation.h"
#include "Simulation/wavesimulation.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    Simulation simulation;
    SimulationMecanic simulationMecanic;
    WaveSimulation waveSimulation;
    InterferenceSimulation interferenceSimulation;
    SpringSimulation springSimulation;
    ThermodynamicSimulation thermoSimulation;

    engine.rootContext()->setContextProperty("simulation", &simulation);
    engine.rootContext()->setContextProperty("simulationMecanic", &simulationMecanic);
    engine.rootContext()->setContextProperty("waveSimulation", &waveSimulation);
    engine.rootContext()->setContextProperty("interferenceSimulation", &interferenceSimulation);
    engine.rootContext()->setContextProperty("springSimulation", &springSimulation);
    engine.rootContext()->setContextProperty("thermoSimulation", &thermoSimulation);

    engine.loadFromModule("PhysicsSimulationEngine", "Main");

    if (engine.rootObjects().isEmpty())
        return -1;

    return app.exec();
}
