import QtQuick 2.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: pendulum3dView
    objectName: "pendulum3dView"

    color: "#151922"
    clip: true

    // The backend keeps its historical pixel unit. One hundred pixels is one
    // world unit in this scene so the 3D scale stays easy to inspect.
    property real worldLength: Math.max(0.5, simulationMecanic.length / 100.0)
    property real angleRad: simulationMecanic.angle * Math.PI / 180.0
    property real groundClearance: 0.55
    property real cameraDistance: Math.max(6.5, worldLength * 2.4 + 2.5)
    property vector3d bobPosition: Qt.vector3d(
        worldLength * Math.sin(angleRad),
        -worldLength * Math.cos(angleRad),
        0
    )
    property real bobScale: 0.0045 + simulationMecanic.mass * 0.00008

    View3D {
        id: pendulum3dScene
        objectName: "pendulum3dScene"
        anchors.fill: parent
        renderMode: View3D.Offscreen

        environment: SceneEnvironment {
            backgroundMode: SceneEnvironment.Color
            clearColor: "#151922"
        }

        Node {
            id: pendulumWorld

            Node {
                id: cameraOrigin
                position: Qt.vector3d(0, -pendulum3dView.worldLength / 2, 0)

                // OrbitCameraController requires its camera to be a child of
                // the origin it rotates around.
                PerspectiveCamera {
                    id: pendulumCamera
                    position: Qt.vector3d(0, 0.15, pendulum3dView.cameraDistance)
                    clipNear: 0.01
                    clipFar: 100
                }
            }

            DirectionalLight {
                eulerRotation: Qt.vector3d(-35, -25, 0)
                brightness: 1.3
            }

            PointLight {
                position: Qt.vector3d(2, 3, 4)
                color: "#9fc7ff"
                brightness: 80
                quadraticFade: 1
            }

            // #Cube is 100 units tall: this support spans from the floor to
            // the pivot exactly once, with no doubled height. It sits behind
            // the motion plane so its 1.8 x 0.4 transverse footprint cannot
            // mask the rod or the largest bob (diameter 0.85).
            Model {
                source: "#Cube"
                position: Qt.vector3d(0, -(pendulum3dView.worldLength + pendulum3dView.groundClearance) / 2, -1.5)
                scale: Qt.vector3d(0.018, (pendulum3dView.worldLength + pendulum3dView.groundClearance) / 100.0, 0.004)
                materials: PrincipledMaterial {
                    baseColor: "#66748a"
                    roughness: 0.58
                    metalness: 0.25
                }
            }

            Model {
                source: "#Cube"
                position: Qt.vector3d(0, 0.08, 0)
                scale: Qt.vector3d(0.035, 0.0025, 0.025)
                materials: PrincipledMaterial {
                    baseColor: "#8ab4ff"
                    roughness: 0.38
                    metalness: 0.3
                }
            }

            Model {
                source: "#Sphere"
                position: Qt.vector3d(0, 0, 0)
                scale: Qt.vector3d(0.007, 0.007, 0.007)
                materials: PrincipledMaterial {
                    baseColor: "#ffffff"
                    roughness: 0.24
                    metalness: 0.12
                }
            }

            // A cube scaled along Y is the visible rope/tige. Its center and
            // angle are derived directly from the backend angle and length.
            Node {
                id: pendulumArm
                position: Qt.vector3d(
                    pendulum3dView.bobPosition.x / 2,
                    pendulum3dView.bobPosition.y / 2,
                    0
                )
                eulerRotation.z: pendulum3dView.angleRad * 180.0 / Math.PI

                Model {
                    source: "#Cube"
                    // The built-in #Cube is 100 units long on each axis.
                    scale: Qt.vector3d(0.0035, pendulum3dView.worldLength / 100.0, 0.0035)
                    materials: PrincipledMaterial {
                        baseColor: "#dfe6ee"
                        roughness: 0.42
                        metalness: 0.18
                    }
                }
            }

            Model {
                source: "#Sphere"
                position: pendulum3dView.bobPosition
                scale: Qt.vector3d(
                    pendulum3dView.bobScale,
                    pendulum3dView.bobScale,
                    pendulum3dView.bobScale
                )
                materials: PrincipledMaterial {
                    baseColor: "#ffffff"
                    roughness: 0.2
                    metalness: 0.18
                }
            }

            Model {
                source: "#Rectangle"
                position: Qt.vector3d(0, -pendulum3dView.worldLength - pendulum3dView.groundClearance, 0)
                eulerRotation.x: -90
                scale: Qt.vector3d(0.07, 0.07, 0.07)
                materials: PrincipledMaterial {
                    baseColor: "#232938"
                    roughness: 0.88
                    metalness: 0.05
                }
            }
        }

        // The helper owns the input area: drag to orbit around the pivot,
        // wheel to zoom. It never starts or stops the physics backend.
        OrbitCameraController {
            anchors.fill: parent
            origin: cameraOrigin
            camera: pendulumCamera
        }
    }

    Rectangle {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: 16
        width: 285
        height: 42
        radius: 12
        color: "#232938"
        border.color: "#3a4257"
        border.width: 1
        opacity: 0.94

        Text {
            anchors.fill: parent
            anchors.leftMargin: 14
            anchors.rightMargin: 14
            text: "Camera  •  glisser pour orbiter  /  molette pour zoomer"
            color: "#dfe6ee"
            font.pixelSize: 13
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }
}
