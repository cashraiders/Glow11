import SceneKit
import UIKit

enum FoundryWorldMode: Equatable {
    case orbit
    case walk
}

struct FoundryWorldEdge {
    let a: FoundryPoint
    let b: FoundryPoint

    var center: FoundryPoint { point(at: length / 2) }
    var length: Double { hypot(b.x - a.x, b.z - a.z) }
    var angle: Double { -atan2(b.z - a.z, b.x - a.x) }

    func point(at distance: Double) -> FoundryPoint {
        let factor = distance / max(length, 0.0001)
        return FoundryPoint(x: a.x + (b.x - a.x) * factor, z: a.z + (b.z - a.z) * factor)
    }

    func projection(of point: FoundryPoint) -> Double {
        ((b.x - a.x) * (point.x - a.x) + (b.z - a.z) * (point.z - a.z)) / max(length, 0.0001)
    }

    func distance(to point: FoundryPoint) -> Double {
        let nearest = self.point(at: min(length, max(0, projection(of: point))))
        return hypot(point.x - nearest.x, point.z - nearest.z)
    }
}

private struct FoundryWorldAperture {
    var offset: Double
    var width: Double
    var sill: Double
    var top: Double
    var glazed: Bool

    var start: Double { offset - width / 2 }
    var end: Double { offset + width / 2 }
}

@MainActor
final class FoundryWorldBuilder {
    let scene: SCNScene
    let camera: SCNNode
    let project: FoundryProject
    let mode: FoundryWorldMode
    let stage: FoundryWorldEdge
    let orbitSize: Double
    let connections: [FoundryConnection]
    private let factory: any FoundryWorldSceneFactory

    init(project: FoundryProject, mode: FoundryWorldMode, focus: UUID?) {
        self.project = project
        self.mode = mode
        connections = project.connections
        let roomBelow = project.rooms.first { $0.id == focus } ?? project.rooms.first
        let outline = project.rooms.flatMap(\.worldOutline)
        let stage = FoundryWorldEdge(
            a: FoundryPoint(x: outline.map(\.x).min() ?? -3, z: outline.map(\.z).min() ?? -3),
            b: FoundryPoint(x: outline.map(\.x).max() ?? 3, z: outline.map(\.z).max() ?? 3)
        )
        self.stage = stage
        let size = max(4, max(stage.b.x - stage.a.x, stage.b.z - stage.a.z))
        orbitSize = size
        let weather = roomBelow?.weather ?? .clear
        let mood = FoundryWorldMood.make(roomBelow?.lighting ?? .goldenHour, weather: weather)
        let factory = mode.makeSceneFactory()
        self.factory = factory
        let camera = factory.makeCamera(orbitSize: size)
        self.camera = camera
        scene = factory.makeStage(camera: camera, mood: mood, weather: weather, center: stage.center, orbitSize: size)
        for room in project.rooms {
            buildRoom(room)
        }
        for connection in connections {
            buildConnector(connection)
        }
    }

    private func buildRoom(_ room: FoundryRoom) {
        let shell = factory.makeRoomShell(room)
        scene.rootNode.addChildNode(shell)
        let edges = makeEdges(room.outline)
        let windows = windowCandidates(edges)
        for (index, edge) in edges.enumerated() {
            installWall(edge, in: shell, room: room, hasWindows: windows.contains(index))
        }
        if factory.includesInteriorEffects {
            let roomMood = FoundryWorldMood.make(room.lighting, weather: room.weather)
            let bounce = FoundryWorldCraft.light(
                shell, type: .omni, color: roomMood.sun, intensity: roomMood.fill * 0.71,
                position: SCNVector3(0, room.height * 0.86, 0)
            )
            bounce.attenuationStartDistance = 1.2
            bounce.attenuationEndDistance = CGFloat(max(room.width, room.depth) * 1.2)
            bounce.attenuationFalloffExponent = 1.7
        }
        for object in room.objects {
            installObject(object, in: shell, room: room)
        }
    }

    private func makeEdges(_ outline: [FoundryPoint]) -> [FoundryWorldEdge] {
        FoundryPlanGeometry.edges(outline).map { FoundryWorldEdge(a: $0.0, b: $0.1) }
    }

    private func windowCandidates(_ edges: [FoundryWorldEdge]) -> Set<Int> {
        let eligible = edges.enumerated().filter { $0.element.length >= 2.3 }
        let north = eligible.min { $0.element.center.z < $1.element.center.z }?.offset
        let west = eligible.min { $0.element.center.x < $1.element.center.x }?.offset
        return Set([north, west].compactMap { $0 })
    }

    private func installWall(_ edge: FoundryWorldEdge, in shell: SCNNode, room: FoundryRoom, hasWindows: Bool) {
        let wall = SCNNode()
        wall.position = SCNVector3(edge.center.x, 0, edge.center.z)
        wall.eulerAngles.y = Float(edge.angle)
        shell.addChildNode(wall)
        let material = FoundryWorldCraft.finish(room.wall)
        let height = factory.wallHeight(for: room, along: edge)
        let shouldCut = height < room.height
        let trim = trimMaterial(room.style)
        let apertures = shouldCut ? [] : openings(for: edge, room: room, canGlaze: hasWindows)
        wallSegments(on: wall, length: edge.length, height: height, material: material, apertures: apertures)
        if shouldCut {
            FoundryWorldCraft.box(wall, trim, width: edge.length + 0.08, height: 0.044, depth: 0.18, y: height + 0.02, radius: 0.008)
        } else {
            for opening in apertures {
                if opening.glazed {
                    installWindow(opening, on: wall, room: room, frame: trim)
                } else {
                    installJamb(opening, on: wall, frame: trim)
                }
            }
        }
        installWallTrim(on: wall, length: edge.length, height: height, trim: trim, style: room.style, apertures: apertures)
    }

    private func openings(for edge: FoundryWorldEdge, room: FoundryRoom, canGlaze: Bool) -> [FoundryWorldAperture] {
        let doors = connections.compactMap { connection -> FoundryWorldAperture? in
            let worldPoint: FoundryPoint
            if connection.roomA == room.id {
                worldPoint = connection.from
            } else if connection.roomB == room.id {
                worldPoint = connection.to
            } else {
                return nil
            }
            let point = FoundryPoint(x: worldPoint.x - room.x, z: worldPoint.z - room.z)
            let distance = edge.projection(of: point)
            let width = min(edge.length * 0.78, connection.width)
            guard edge.distance(to: point) < 0.10, distance > 0.12, distance < edge.length - 0.12 else { return nil }
            let clamped = min(edge.length - width / 2 - 0.095, max(width / 2 + 0.095, distance))
            return FoundryWorldAperture(offset: clamped - edge.length / 2, width: width, sill: 0, top: min(room.height * 0.87, 2.43), glazed: false)
        }
        if !doors.isEmpty { return coalesceDoors(doors) }
        guard canGlaze else { return [] }
        let widthFactor = room.style == .industrial ? 0.78 : 0.67
        let sill = max(0.51, room.height * (room.style == .desert ? 0.32 : 0.23))
        return [.init(offset: 0, width: edge.length * widthFactor, sill: sill, top: room.height * 0.86, glazed: true)]
    }

    private func coalesceDoors(_ doors: [FoundryWorldAperture]) -> [FoundryWorldAperture] {
        var result: [FoundryWorldAperture] = []
        for door in doors.sorted(by: { $0.start < $1.start }) {
            if let previous = result.last, previous.end >= door.start {
                let left = previous.start
                let right = max(previous.end, door.end)
                result[result.count - 1].offset = (left + right) / 2
                result[result.count - 1].width = right - left
            } else {
                result.append(door)
            }
        }
        return result
    }

    private func wallSegments(on wall: SCNNode, length: Double, height: Double, material: SCNMaterial, apertures: [FoundryWorldAperture]) {
        var start = -length / 2
        for opening in apertures {
            panel(wall, material, from: start, to: opening.start, bottom: 0, top: height)
            panel(wall, material, from: opening.start, to: opening.end, bottom: 0, top: opening.sill)
            panel(wall, material, from: opening.start, to: opening.end, bottom: opening.top, top: height)
            start = opening.end
        }
        panel(wall, material, from: start, to: length / 2, bottom: 0, top: height)
    }

    private func panel(_ wall: SCNNode, _ material: SCNMaterial, from: Double, to: Double, bottom: Double, top: Double) {
        guard to - from > 0.001, top - bottom > 0.001 else { return }
        FoundryWorldCraft.box(wall, material, width: to - from + 0.006, height: top - bottom, depth: 0.14, x: (from + to) / 2, y: (bottom + top) / 2, radius: 0.010)
    }

    private func trimMaterial(_ style: FoundryStyle) -> SCNMaterial {
        switch style {
        case .brutalist: FoundryWorldCraft.finish(.charcoal)
        case .japandi: FoundryWorldCraft.finish(.walnut)
        case .bauhaus: FoundryWorldCraft.finish(.rust)
        case .industrial: FoundryWorldCraft.finish(.steel)
        case .organic: FoundryWorldCraft.finish(.oak)
        case .desert: FoundryWorldCraft.finish(.terracotta)
        }
    }

    private func installWallTrim(on wall: SCNNode, length: Double, height: Double, trim: SCNMaterial, style: FoundryStyle, apertures: [FoundryWorldAperture]) {
        let gaps = apertures.filter { !$0.glazed }
        var start = -length / 2
        for gap in gaps {
            baseboard(on: wall, from: start, to: gap.start, material: trim)
            start = gap.end
        }
        baseboard(on: wall, from: start, to: length / 2, material: trim)
        guard height > 1, style == .japandi || style == .brutalist || style == .industrial else { return }
        let pitch = style == .japandi ? 0.52 : 1.18
        let count = min(24, Int(length / pitch))
        for index in 1...max(1, count) {
            let x = -length * 0.5 + length * Double(index) / Double(count + 1)
            guard !apertures.contains(where: { x > $0.start - 0.08 && x < $0.end + 0.08 }) else { continue }
            FoundryWorldCraft.box(wall, trim, width: style == .brutalist ? 0.016 : 0.037, height: height, depth: 0.155, x: x, y: height / 2)
        }
    }

    private func baseboard(on wall: SCNNode, from: Double, to: Double, material: SCNMaterial) {
        guard to - from > 0.045 else { return }
        FoundryWorldCraft.box(wall, material, width: to - from, height: 0.075, depth: 0.173, x: (from + to) / 2, y: 0.035, radius: 0.006)
    }

    private func installJamb(_ opening: FoundryWorldAperture, on wall: SCNNode, frame: SCNMaterial) {
        let thickness = 0.047
        for x in [opening.start, opening.end] {
            FoundryWorldCraft.box(wall, frame, width: thickness, height: opening.top, depth: 0.204, x: x, y: opening.top / 2, radius: 0.007)
        }
        FoundryWorldCraft.box(wall, frame, width: opening.width + thickness, height: thickness, depth: 0.204, x: opening.offset, y: opening.top, radius: 0.007)
    }

    private func installWindow(_ opening: FoundryWorldAperture, on wall: SCNNode, room: FoundryRoom, frame: SCNMaterial) {
        let height = opening.top - opening.sill
        let y = opening.sill + height / 2
        let mood = FoundryWorldMood.make(room.lighting, weather: room.weather)
        let glazing = FoundryWorldCraft.weatherImage(mood, weather: room.weather)
        let glass = SCNMaterial()
        glass.isDoubleSided = true
        glass.lightingModel = .constant
        glass.diffuse.contents = glazing
        let plane = SCNPlane(width: opening.width, height: height)
        FoundryWorldCraft.install(plane, on: wall, glass, x: opening.offset, y: y)
        for border in [opening.sill, opening.top] {
            FoundryWorldCraft.box(wall, frame, width: opening.width + 0.05, height: 0.045, depth: 0.20, x: opening.offset, y: border, radius: 0.006)
        }
        let sections = min(7, max(2, Int(opening.width / (room.style == .industrial ? 0.65 : 1.25))))
        for mullion in 0...sections {
            let x = opening.start + opening.width * Double(mullion) / Double(sections)
            FoundryWorldCraft.box(wall, frame, width: 0.038, height: height, depth: 0.16, x: x, y: y, radius: 0.005)
        }
        if room.style == .industrial {
            FoundryWorldCraft.box(wall, frame, width: opening.width, height: 0.030, depth: 0.16, x: opening.offset, y: y, radius: 0.004)
        }
        if factory.includesInteriorEffects {
            addWindowLight(on: wall, opening: opening, mood: mood, room: room)
            if room.weather == .rain || room.weather == .snow {
                installPrecipitation(on: wall, room: room, opening: opening)
            }
        }
    }

    private func addWindowLight(on wall: SCNNode, opening: FoundryWorldAperture, mood: FoundryWorldMood, room: FoundryRoom) {
        let light = FoundryWorldCraft.light(
            wall, type: .spot, color: mood.sun, intensity: mood.directional * 0.48,
            position: SCNVector3(opening.offset, opening.top - 0.16, 0.20),
            angles: SCNVector3(-0.49, .pi, 0)
        )
        light.spotInnerAngle = 30
        light.spotOuterAngle = 102
        light.attenuationStartDistance = 1.12
        light.attenuationEndDistance = CGFloat(max(room.width, room.depth))
    }

    private func installPrecipitation(on wall: SCNNode, room: FoundryRoom, opening: FoundryWorldAperture) {
        let snow = room.weather == .snow
        let emitter = SCNParticleSystem()
        emitter.emitterShape = SCNBox(width: opening.width, height: 0.04, length: 0.18, chamferRadius: 0)
        emitter.birthRate = snow ? 19 : 54
        let windowHeight = opening.top - opening.sill
        emitter.particleLifeSpan = windowHeight / (snow ? 0.80 : 3.15)
        emitter.particleVelocity = snow ? 0.7 : 2.7
        emitter.particleVelocityVariation = snow ? 0.2 : 0.45
        emitter.particleSize = snow ? 0.020 : 0.0065
        emitter.stretchFactor = snow ? 0 : 0.11
        emitter.particleColor = UIColor.white.withAlphaComponent(snow ? 0.75 : 0.37)
        emitter.emittingDirection = SCNVector3(0.11, -1, 0)
        emitter.spreadingAngle = snow ? 9 : 2
        emitter.loops = true
        let holder = SCNNode()
        holder.position = SCNVector3(opening.offset, opening.top - 0.01, 0)
        holder.addParticleSystem(emitter)
        wall.addChildNode(holder)
    }

    private func installObject(_ object: FoundryPlacement, in shell: SCNNode, room: FoundryRoom) {
        let item = object.item
        let figure = FoundryWorldObjectBuilder(item: item).build()
        let y: Double
        switch item.form {
        case .pendant: y = room.height - item.height
        case .picture: y = max(0.18, 1.38 - item.height * 0.5)
        default: y = 0
        }
        figure.position = SCNVector3(object.x, y, object.z)
        figure.eulerAngles.y = Float(-object.rotation * .pi / 180)
        shell.addChildNode(figure)
        if factory.includesInteriorEffects, [.floorLamp, .tableLamp, .pendant].contains(item.form) {
            let glow = FoundryWorldCraft.light(figure, type: .omni, color: FoundryWorldCraft.color(0xFFC78F), intensity: 85, position: SCNVector3(0, item.height * 0.66, 0))
            glow.attenuationStartDistance = 0.68
            glow.attenuationEndDistance = 2.6
        }
    }

    private func buildConnector(_ connection: FoundryConnection) {
        let edge = FoundryWorldEdge(a: connection.from, b: connection.to)
        guard edge.length >= 0.025 else { return }
        let link = factory.makeCorridor(length: edge.length, width: connection.width)
        link.position = SCNVector3(edge.center.x, 0, edge.center.z)
        link.eulerAngles.y = Float(edge.angle)
        scene.rootNode.addChildNode(link)
    }
}
