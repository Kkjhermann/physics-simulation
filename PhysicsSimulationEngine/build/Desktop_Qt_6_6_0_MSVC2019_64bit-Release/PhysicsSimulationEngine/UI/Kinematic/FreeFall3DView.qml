import QtQuick 2.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: freeFall3dView
    objectName: "freeFall3dView"

    color: "#151922"
    clip: true

    // simulation uses pixels for positions and ratio is cm per pixel.
    // The renderer maps centimetres to decimetre-like scene units only here.
    property real worldPerPixel: Math.max(0.0001, simulation.ratio / 10.0)
    property real objectRadiusWorld: 20.0 * worldPerPixel
    property real xWorld: simulation.x * worldPerPixel
    property real yWorld: simulation.y * worldPerPixel
    property real leftWallWorld: simulation.left_wall * worldPerPixel
    property real rightWallWorld: simulation.right_wall * worldPerPixel
    property real groundWorld: simulation.ground * worldPerPixel
    property real wallThicknessWorld: 6.0 * worldPerPixel
    property real sceneCenterX: (leftWallWorld + rightWallWorld) / 2.0
    property real sceneWidth: Math.max(1.0, rightWallWorld - leftWallWorld)
    property real sceneHeight: Math.max(1.0, groundWorld)
    property real cameraDistance: Math.max(6.5,
                                           Math.max(sceneWidth, sceneHeight) * 1.8 + 2.5)
    property real velocityVectorLength: Math.min(
        Math.max(sceneWidth, sceneHeight) * 0.35,
        simulation.speedMagnitude * 0.01
    )
    property real velocityAngleRad: simulation.speedAngle * Math.PI / 180.0

    View3D {
        id: freeFall3dScene
        objectName: "freeFall3dScene"
        anchors.fill: parent
        renderMode: View3D.Offscreen
        camera: freeFallCamera

        environment: SceneEnvironment {
            backgroundMode: SceneEnvironment.Color
            clearColor: "#151922"
        }

        Node {
            id: freeFallWorld

            Node {
                id: cameraOrigin

                PerspectiveCamera {
                    id: freeFallCamera
                    position: Qt.vector3d(0, 0.15,
                                          freeFall3dView.cameraDistance)
                    clipNear: 0.01
                    clipFar: 200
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

            // The walls use the backend collision-center coordinates with the
            // 20 pixel object radius converted to a visual surface offset.
            Model {
                source: "#Cube"
                position: Qt.vector3d(
                    freeFall3dView.leftWallWorld -
                        freeFall3dView.objectRadiusWorld -
                        freeFall3dView.sceneCenterX,
                    -freeFall3dView.objectRadiusWorld / 2.0,
                    0
                )
                scale: Qt.vector3d(
                    freeFall3dView.wallThicknessWorld / 100.0,
                    (freeFall3dView.sceneHeight +
                     freeFall3dView.objectRadiusWorld) / 100.0,
                    freeFall3dView.wallThicknessWorld / 100.0
                )
                materials: PrincipledMaterial {
                    baseColor: "#888888"
                    roughness: 0.7
                    metalness: 0.05
                }
            }

            Model {
                source: "#Cube"
                position: Qt.vector3d(
                    freeFall3dView.rightWallWorld +
                        freeFall3dView.objectRadiusWorld -
                        freeFall3dView.sceneCenterX,
                    -freeFall3dView.objectRadiusWorld / 2.0,
                    0
                )
                scale: Qt.vector3d(
                    freeFall3dView.wallThicknessWorld / 100.0,
                    (freeFall3dView.sceneHeight +
                     freeFall3dView.objectRadiusWorld) / 100.0,
                    freeFall3dView.wallThicknessWorld / 100.0
                )
                materials: PrincipledMaterial {
                    baseColor: "#888888"
                    roughness: 0.7
                    metalness: 0.05
                }
            }

            Model {
                source: "#Rectangle"
                position: Qt.vector3d(
                    0,
                    -freeFall3dView.sceneHeight / 2.0 -
                        freeFall3dView.objectRadiusWorld,
                    0
                )
                eulerRotation.x: -90
                scale: Qt.vector3d(
                    (freeFall3dView.sceneWidth +
                     2.0 * freeFall3dView.objectRadiusWorld) / 100.0,
                    0.07,
                    0.07
                )
                materials: PrincipledMaterial {
                    baseColor: "#ffffff"
                    roughness: 0.88
                    metalness: 0.05
                }
            }

            Model {
                source: "#Sphere"
                position: Qt.vector3d(
                    freeFall3dView.xWorld - freeFall3dView.sceneCenterX,
                    freeFall3dView.sceneHeight / 2.0 - freeFall3dView.yWorld,
                    0
                )
                scale: Qt.vector3d(
                    freeFall3dView.objectRadiusWorld / 50.0,
                    freeFall3dView.objectRadiusWorld / 50.0,
                    freeFall3dView.objectRadiusWorld / 50.0
                )
                materials: PrincipledMaterial {
                    baseColor: "#ffffff"
                    roughness: 0.2
                    metalness: 0.18
                }
            }

            // One cylinder represents the current velocity vector; its length
            // is display-only and never feeds back into the simulation.
            Model {
                source: "#Cylinder"
                visible: freeFall3dView.velocityVectorLength > 0.001
                position: Qt.vector3d(
                    freeFall3dView.xWorld - freeFall3dView.sceneCenterX +
                        Math.cos(freeFall3dView.velocityAngleRad) *
                        freeFall3dView.velocityVectorLength / 2.0,
                    freeFall3dView.sceneHeight / 2.0 - freeFall3dView.yWorld +
                        Math.sin(freeFall3dView.velocityAngleRad) *
                        freeFall3dView.velocityVectorLength / 2.0,
                    0
                )
                eulerRotation.z: -freeFall3dView.velocityAngleRad * 180.0 / Math.PI
                scale: Qt.vector3d(
                    0.0008,
                    freeFall3dView.velocityVectorLength / 100.0,
                    0.0008
                )
                materials: PrincipledMaterial {
                    baseColor: "#4a90ff"
                    roughness: 0.42
                    metalness: 0.18
                }
            }
        }

        OrbitCameraController {
            anchors.fill: parent
            origin: cameraOrigin
            camera: freeFallCamera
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
