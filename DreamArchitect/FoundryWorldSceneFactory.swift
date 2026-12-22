import SceneKit
import UIKit

@MainActor
protocol FoundryWorldSceneFactory {
    var includesInteriorEffects: Bool { get }

    func makeCamera(orbitSize: Double) -> SCNNode
    func makeStage(
        camera: SCNNode,
        mood: FoundryWorldMood,
        weather: FoundryWeather,
        center: FoundryPoint,
        orbitSize: Double
    ) -> SCNScene
    func makeRoomShell(_ room: FoundryRoom) -> SCNNode
    func wallHeight(for room: FoundryRoom, along edge: FoundryWorldEdge) -> Double
    func makeCorridor(length: Double, width: Double) -> SCNNode
}

extension FoundryWorldMode {
    @MainActor
    func makeSceneFactory() -> any FoundryWorldSceneFactory {
        switch self {
        case .orbit: FoundryOrbitSceneFactory()
        case .walk: FoundryWalkSceneFactory()
        }
    }
}

struct FoundryOrbitSceneFactory: FoundryWorldSceneFactory {
    let includesInteriorEffects = false

    func makeCamera(orbitSize: Double) -> SCNNode {
        cameraNode(
            fieldOfView: 37, near: max(0.06, orbitSize * 0.014),
            far: max(130, orbitSize * 16), exposure: -0.40
        )
    }

    func makeStage(
        camera: SCNNode,
        mood: FoundryWorldMood,
        weather: FoundryWeather,
        center: FoundryPoint,
        orbitSize: Double
    ) -> SCNScene {
        let scene = litStage(
            camera: camera, mood: mood, center: center, orbitSize: orbitSize,
            groundTint: 0x222027, environmentIntensity: 0.19, sunStrength: 0.55
        )
        scene.background.contents = FoundryWorldCraft.color(0x1C1B20)
        return scene
    }

    func makeRoomShell(_ room: FoundryRoom) -> SCNNode {
        flooredShell(room)
    }

    func wallHeight(for room: FoundryRoom, along edge: FoundryWorldEdge) -> Double {
        let outward = FoundryPoint(x: edge.b.z - edge.a.z, z: edge.a.x - edge.b.x)
        let facingCamera = outward.dot(.init(x: 0.62, z: 0.78)) > edge.length * 0.10
        return facingCamera ? min(0.46, room.height * 0.21) : room.height
    }

    func makeCorridor(length: Double, width: Double) -> SCNNode {
        corridorDeck(length: length, width: width, sides: 0.17)
    }
}

struct FoundryWalkSceneFactory: FoundryWorldSceneFactory {
    let includesInteriorEffects = true

    func makeCamera(orbitSize: Double) -> SCNNode {
        cameraNode(fieldOfView: 73, near: 0.04, far: 130, exposure: -0.75)
    }

    func makeStage(
        camera: SCNNode,
        mood: FoundryWorldMood,
        weather: FoundryWeather,
        center: FoundryPoint,
        orbitSize: Double
    ) -> SCNScene {
        let scene = litStage(
            camera: camera, mood: mood, center: center, orbitSize: orbitSize,
            groundTint: 0x303037, environmentIntensity: 0.16, sunStrength: 0.26
        )
        scene.background.contents = scene.lightingEnvironment.contents
        if weather == .fog {
            scene.fogColor = mood.horizon
            scene.fogStartDistance = 11
            scene.fogEndDistance = 36
        }
        return scene
    }

    func makeRoomShell(_ room: FoundryRoom) -> SCNNode {
        let shell = flooredShell(room)
        let ceiling = FoundryWorldCraft.finish(room.wall, tone: 1.13)
        FoundryWorldCraft.polygon(room.outline, depth: 0.10, at: room.height + 0.05, material: ceiling, parent: shell)
        return shell
    }

    func wallHeight(for room: FoundryRoom, along edge: FoundryWorldEdge) -> Double {
        room.height
    }

    func makeCorridor(length: Double, width: Double) -> SCNNode {
        let link = corridorDeck(length: length, width: width, sides: 2.43)
        FoundryWorldCraft.box(link, FoundryWorldCraft.finish(.charcoal), width: length + 0.15, height: 0.08, depth: width, y: 2.43)
        let lamp = FoundryWorldCraft.light(link, type: .omni, color: FoundryWorldCraft.color(0xFFCE8F), intensity: 165, position: SCNVector3(0, 2.21, 0))
        lamp.attenuationEndDistance = 5
        return link
    }
}

private extension FoundryWorldSceneFactory {
    func cameraNode(fieldOfView: CGFloat, near: Double, far: Double, exposure: CGFloat) -> SCNNode {
        let optics = SCNCamera()
        optics.fieldOfView = fieldOfView
        optics.zNear = near
        optics.zFar = far
        optics.wantsHDR = true
        optics.wantsExposureAdaptation = false
        optics.exposureOffset = exposure
        optics.whitePoint = 2.8
        let camera = SCNNode()
        camera.camera = optics
        return camera
    }

    func litStage(
        camera: SCNNode,
        mood: FoundryWorldMood,
        center: FoundryPoint,
        orbitSize: Double,
        groundTint: UInt32,
        environmentIntensity: CGFloat,
        sunStrength: CGFloat
    ) -> SCNScene {
        let scene = SCNScene()
        scene.rootNode.addChildNode(camera)
        scene.lightingEnvironment.contents = FoundryWorldCraft.environment(mood)
        scene.lightingEnvironment.intensity = environmentIntensity

        let ground = SCNFloor()
        ground.reflectivity = 0
        let groundSurface = FoundryWorldCraft.surface(FoundryWorldCraft.color(groundTint))
        FoundryWorldCraft.install(ground, on: scene.rootNode, groundSurface, y: -0.29)
        _ = FoundryWorldCraft.light(
            scene.rootNode, type: .ambient, color: FoundryWorldCraft.color(0xDCE2FF),
            intensity: mood.ambient * 0.34
        )
        let sun = FoundryWorldCraft.light(
            scene.rootNode, type: .directional, color: mood.sun, intensity: mood.directional * sunStrength,
            position: SCNVector3(center.x + 5, 10, center.z + 4), angles: SCNVector3(-0.88, 0.52, -0.23)
        )
        sun.castsShadow = true
        sun.shadowMapSize = CGSize(width: 1536, height: 1536)
        sun.shadowColor = UIColor.black.withAlphaComponent(0.55)
        sun.shadowSampleCount = 8
        sun.orthographicScale = CGFloat(min(36, orbitSize * 1.8))
        sun.maximumShadowDistance = 60
        _ = FoundryWorldCraft.light(
            scene.rootNode, type: .directional, color: FoundryWorldCraft.color(0xA6B8DF),
            intensity: mood.fill * 0.28, angles: SCNVector3(-0.39, -2.29, 0.20)
        )
        return scene
    }

    func flooredShell(_ room: FoundryRoom) -> SCNNode {
        let shell = SCNNode()
        shell.name = room.name
        shell.position = SCNVector3(room.x, 0, room.z)
        let floor = FoundryWorldCraft.specialFloor(room.floor, width: room.width, depth: room.depth)
        FoundryWorldCraft.polygon(room.outline, depth: 0.17, at: -0.082, material: floor, parent: shell)
        return shell
    }

    func corridorDeck(length: Double, width: Double, sides height: Double) -> SCNNode {
        let link = SCNNode()
        FoundryWorldCraft.box(
            link, FoundryWorldCraft.finish(.oak),
            width: length + 0.16, height: 0.17, depth: width, y: -0.079, radius: 0.012
        )
        for side in [-1.0, 1.0] {
            FoundryWorldCraft.box(
                link, FoundryWorldCraft.finish(.charcoal), width: length + 0.14,
                height: height, depth: 0.095, y: height / 2, z: side * width / 2, radius: 0.009
            )
        }
        return link
    }
}
