import QtQuick 2.15
import QtQuick3D 6.6
import QtQuick3D.Helpers 6.6

Rectangle {
    id: spring3dView
    objectName: "spring3dView"

    color: "#151922"
    clip: true

    // The backend remains in pixels. The renderer alone maps 100 pixels to
    // one world unit, matching the scale used by the pendulum scene.
    property real positionWorld: Math.max(0.5, springSimulation.position / 100.0)
    property real groundClearance: 0.55
    property real massRadius: 0.4
    property real cameraDistance: Math.max(6.5, positionWorld * 2.4 + 2.5)

    property int coilCount: 14
    property real coilTop: -0.22
    property real coilBottom: Math.min(coilTop - 0.18,
                                       -positionWorld + massRadius)
    property real coilAmplitude: 0.16

    function coilPointX(pointIndex) {
        if (pointIndex === 0 || pointIndex === coilCount)
            return 0
        return pointIndex % 2 === 0 ? -coilAmplitude : coilAmplitude
    }

    function coilPointY(pointIndex) {
        return coilTop + (coilBottom - coilTop) * pointIndex / coilCount
    }

    function coilSegmentLength(segmentIndex) {
        var x1 = coilPointX(segmentIndex)
        var x2 = coilPointX(segmentIndex + 1)
        var y1 = coilPointY(segmentIndex)
        var y2 = coilPointY(segmentIndex + 1)
        return Math.sqrt((x2 - x1) * (x2 - x1) +
                         (y2 - y1) * (y2 - y1))
    }

    function coilSegmentAngle(segmentIndex) {
        var dx = coilPointX(segmentIndex + 1) - coilPointX(segmentIndex)
        var dy = coilPointY(segmentIndex + 1) - coilPointY(segmentIndex)
        return Math.atan2(-dx, dy) * 180.0 / Math.PI
    }

    View3D {
        id: spring3dScene
        objectName: "spring3dScene"
        anchors.fill: parent
        renderMode: View3D.Offscreen
        camera: springCamera

        environment: SceneEnvironment {
            backgroundMode: SceneEnvironment.Color
            clearColor: "#151922"
        }

        Node {
            id: springWorld

            Node {
                id: cameraOrigin
                position: Qt.vector3d(0, -spring3dView.positionWorld / 2, 0)

                PerspectiveCamera {
                    id: springCamera
                    position: Qt.vector3d(0, 0.15, spring3dView.cameraDistance)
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

            // The fixed support stays behind the motion plane.
            Model {
                source: "#Cube"
                position: Qt.vector3d(
                    0,
                    -(spring3dView.positionWorld + spring3dView.groundClearance) / 2,
                    -1.5
                )
                scale: Qt.vector3d(
                    0.018,
                    (spring3dView.positionWorld + spring3dView.groundClearance) / 100.0,
                    0.004
                )
                materials: PrincipledMaterial {
                    baseColor: "#66748a"
                    roughness: 0.58
                    metalness: 0.25
                }
            }

            Model {
                source: "#Cube"
                position: Qt.vector3d(0, 0.08, -1.5)
                scale: Qt.vector3d(0.035, 0.0025, 0.004)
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

            // Short lead-in from the fixed anchor to the first spring coil.
            Model {
                source: "#Cylinder"
                position: Qt.vector3d(0, spring3dView.coilTop / 2, 0)
                scale: Qt.vector3d(0.0009, -spring3dView.coilTop / 100.0, 0.0009)
                materials: PrincipledMaterial {
                    baseColor: "#dfe6ee"
                    roughness: 0.42
                    metalness: 0.18
                }
            }

            // Repeated straight cylinder segments form a readable spring
            // silhouette without introducing a second physics calculation.
            Repeater3D {
                model: spring3dView.coilCount

                delegate: Node {
                    required property int index

                    position: Qt.vector3d(
                        (spring3dView.coilPointX(index) +
                         spring3dView.coilPointX(index + 1)) / 2,
                        (spring3dView.coilPointY(index) +
                         spring3dView.coilPointY(index + 1)) / 2,
                        0
                    )
                    eulerRotation.z: spring3dView.coilSegmentAngle(index)

                    Model {
                        source: "#Cylinder"
                        scale: Qt.vector3d(
                            0.0009,
                            spring3dView.coilSegmentLength(index) / 100.0,
                            0.0009
                        )
                        materials: PrincipledMaterial {
                            baseColor: "#dfe6ee"
                            roughness: 0.42
                            metalness: 0.18
                        }
                    }
                }
            }

            Model {
                source: "#Sphere"
                position: Qt.vector3d(0, -spring3dView.positionWorld, 0)
                scale: Qt.vector3d(
                    spring3dView.massRadius / 50.0,
                    spring3dView.massRadius / 50.0,
                    spring3dView.massRadius / 50.0
                )
                materials: PrincipledMaterial {
                    baseColor: "#ffffff"
                    roughness: 0.2
                    metalness: 0.18
                }
            }

            Model {
                source: "#Rectangle"
                position: Qt.vector3d(
                    0,
                    -spring3dView.positionWorld - spring3dView.groundClearance,
                    0
                )
                eulerRotation.x: -90
                scale: Qt.vector3d(0.07, 0.07, 0.07)
                materials: PrincipledMaterial {
                    baseColor: "#232938"
                    roughness: 0.88
                    metalness: 0.05
                }
            }
        }

        OrbitCameraController {
            anchors.fill: parent
            origin: cameraOrigin
            camera: springCamera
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
