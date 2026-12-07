cmake_minimum_required(VERSION 3.16)

project(PhysicsSimulationEngine VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Quick3D)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appPhysicsSimulationEngine
    main.cpp
)

qt_add_qml_module(appPhysicsSimulationEngine
    URI PhysicsSimulationEngine
    VERSION 1.0

    QML_FILES
        Main.qml
        UI/TopMenu.qml

        UI/MechanicsMainView.qml
        UI/WaveMainView.qml
        UI/ThermoMainView.qml
        UI/Thermo/Thermo3DView.qml
        UI/KinematicMainView.qml

        UI/Mecanic/PendulumTestView.qml
        UI/Mecanic/Pendulum3DView.qml
        UI/Mecanic/SpringTestView.qml
        UI/Mecanic/Spring3DView.qml

        UI/Kinematic/FreeFallView.qml
        UI/Kinematic/FreeFall3DView.qml

        UI/Wave/Wave1DView.qml
        UI/Wave/Wave1D3DView.qml
        UI/Wave/Surface2DView.qml
        UI/Wave/Surface3DView.qml
        UI/Wave/InterferenceView.qml
        UI/Wave/Interference3DView.qml

        UI/Object/VectorArrow.qml
        UI/Object/PhysicsObject.qml
        UI/Object/InclinedPlane.qml
        UI/Object/Spring.qml
        UI/Object/Rope.qml
        UI/Object/Pulley.qml

    SOURCES
        Simulation/simulation.cpp
        Simulation/simulation.h

        Simulation/simulationmecanic.cpp
        Simulation/simulationmecanic.h

        Simulation/wavesimulation.cpp
        Simulation/wavesimulation.h
        Simulation/interferencesimulation.h
        Simulation/interferencesimulation.cpp
        Simulation/springsimulation.h
        Simulation/springsimulation.cpp
        Simulation/thermodynamicsimulation.h
        Simulation/thermodynamicsimulation.cpp
  )

target_link_libraries(appPhysicsSimulationEngine
    PRIVATE
        Qt6::Quick
        Qt6::Quick3D
)

set_target_properties(appPhysicsSimulationEngine PROPERTIES
    WIN32_EXECUTABLE TRUE
)

install(TARGETS appPhysicsSimulationEngine
    RUNTIME DESTINATION bin
)
