import Metal
import SceneKit
import SwiftUI
import UIKit

@MainActor
private struct FoundryWorldNavigation {
    var focus: UUID?
    var position = FoundryPoint(x: 0, z: 0)
    var yaw = 0.0
    var pitch = -0.07
    var orbitAngle = 0.67
    var orbitElevation = 0.60
    var zoom = 1.0

    mutating func reset(in builder: FoundryWorldBuilder, focus: UUID?) {
        self.focus = focus
        let room = builder.project.rooms.first { $0.id == focus } ?? builder.project.rooms.first
        yaw = 0
        pitch = -0.08
        orbitAngle = 0.67
        orbitElevation = 0.61
        zoom = 1.0
        guard let room else { return }
        position = walkStart(room, in: builder.project)
        yaw = atan2(room.x - position.x, position.z - room.z)
        if abs(position.x - room.x) < 0.1 && abs(position.z - room.z) < 0.1 {
            yaw = -0.17
        }
    }

    private func walkStart(_ room: FoundryRoom, in project: FoundryProject) -> FoundryPoint {
        let local: [(Double, Double)] = [
            (0.25, 0.34), (0, 0.36), (-0.25, 0.34), (0.34, 0.12), (-0.34, 0.12),
            (0, 0), (0.27, -0.22), (-0.27, -0.23), (0, -0.36), (0.33, -0.34), (-0.33, -0.34)
        ]
        let candidates = local.map { FoundryPoint(x: room.x + room.width * $0.0, z: room.z + room.depth * $0.1) }
        let links = project.connections
        return candidates.first(where: { admit($0, in: project, links: links, ignoring: []) })
            ?? candidates.first(where: { floorIsReachable($0, in: project, links: links) })
            ?? FoundryPoint(x: room.x, z: room.z)
    }

    mutating func drag(_ delta: CGPoint, mode: FoundryWorldMode) {
        if mode == .walk {
            yaw -= delta.x * 0.0058
            pitch = max(-0.88, min(0.88, pitch + delta.y * 0.0058))
        } else {
            orbitAngle -= delta.x * 0.0071
            orbitElevation = max(0.37, min(1.37, orbitElevation + delta.y * 0.0061))
        }
    }

    mutating func pinch(_ scaling: CGFloat) {
        guard scaling > 0 else { return }
        zoom = max(0.49, min(2.85, zoom / scaling))
    }

    mutating func step(_ movement: CGPoint, elapsed: Double, in builder: FoundryWorldBuilder) {
        let project = builder.project
        let links = builder.connections
        let forward = -movement.y * elapsed * 2.45
        let strafe = movement.x * elapsed * 2.45
        let dx = sin(yaw) * forward + cos(yaw) * strafe
        let dz = -cos(yaw) * forward + sin(yaw) * strafe
        let horizontal = FoundryPoint(x: position.x + dx, z: position.z)
        let vertical = FoundryPoint(x: position.x, z: position.z + dz)
        let combined = FoundryPoint(x: position.x + dx, z: position.z + dz)
        let escaped = blockers(at: position, in: project)
        if admit(combined, in: project, links: links, ignoring: escaped) {
            position = combined
        } else if admit(horizontal, in: project, links: links, ignoring: escaped) {
            position = horizontal
        } else if admit(vertical, in: project, links: links, ignoring: escaped) {
            position = vertical
        }
    }

    func apply(to builder: FoundryWorldBuilder, viewport: CGSize = .zero) {
        if builder.mode == .walk {
            builder.camera.position = SCNVector3(position.x, eyeHeight(in: builder.project), position.z)
            builder.camera.eulerAngles = SCNVector3(pitch, -yaw, 0)
            return
        }
        let center = builder.stage.center
        let aspect = viewport.height > 0 ? viewport.width / viewport.height : 1
        let narrowFactor = max(1, 0.82 / max(aspect, 0.40))
        let radius = builder.orbitSize * 2.04 * zoom * narrowFactor
        let aimY = 0.78
        builder.camera.position = SCNVector3(
            center.x + sin(orbitAngle) * cos(orbitElevation) * radius,
            aimY + sin(orbitElevation) * radius,
            center.z + cos(orbitAngle) * cos(orbitElevation) * radius
        )
        builder.camera.look(at: SCNVector3(center.x, aimY, center.z))
    }

    private func eyeHeight(in project: FoundryProject) -> Double {
        let ceiling = project.rooms.first { room in
            room.contains(.init(x: position.x - room.x, z: position.z - room.z))
        }?.height ?? 2.6
        return min(1.59, ceiling * 0.67)
    }

    private func admit(_ point: FoundryPoint, in project: FoundryProject, links: [FoundryConnection], ignoring escape: Set<UUID>) -> Bool {
        floorIsReachable(point, in: project, links: links) && blockers(at: point, in: project).subtracting(escape).isEmpty
    }

    private func floorIsReachable(_ point: FoundryPoint, in project: FoundryProject, links: [FoundryConnection]) -> Bool {
        if links.contains(where: { connectorAllows(point, connection: $0) }) { return true }
        return project.rooms.contains { room in
            let local = FoundryPoint(x: point.x - room.x, z: point.z - room.z)
            return room.contains(local) && distanceFromWalls(local, outline: room.outline) > 0.16
        }
    }

    private func connectorAllows(_ point: FoundryPoint, connection: FoundryConnection) -> Bool {
        let link = FoundryWorldEdge(a: connection.from, b: connection.to)
        let progress = link.projection(of: point)
        if link.length < 0.025 {
            return hypot(point.x - link.a.x, point.z - link.a.z) < connection.width * 0.33
        }
        guard progress >= -0.27, progress <= link.length + 0.27 else { return false }
        let closest = link.point(at: progress)
        return hypot(closest.x - point.x, closest.z - point.z) <= max(0.18, connection.width / 2 - 0.14)
    }

    private func distanceFromWalls(_ point: FoundryPoint, outline: [FoundryPoint]) -> Double {
        FoundryPlanGeometry.edges(outline)
            .map { FoundryWorldEdge(a: $0.0, b: $0.1).distance(to: point) }
            .min() ?? 0
    }

    private func blockers(at point: FoundryPoint, in project: FoundryProject) -> Set<UUID> {
        var ids: Set<UUID> = []
        for room in project.rooms where abs(point.x - room.x) <= room.width / 2 + 0.4 && abs(point.z - room.z) <= room.depth / 2 + 0.4 {
            for object in room.objects where objectBlocks(object, x: point.x - room.x, z: point.z - room.z) {
                ids.insert(object.id)
            }
        }
        return ids
    }

    private func objectBlocks(_ object: FoundryPlacement, x: Double, z: Double) -> Bool {
        let item = object.item
        if [.rug, .pendant, .picture, .bowl, .vase, .bookStack].contains(item.form) { return false }
        let relativeX = x - object.x
        let relativeZ = z - object.z
        let bearing = object.rotation * .pi / 180
        let itemX = cos(bearing) * relativeX + sin(bearing) * relativeZ
        let itemZ = -sin(bearing) * relativeX + cos(bearing) * relativeZ
        return abs(itemX) <= item.width / 2 + 0.13 && abs(itemZ) <= item.depth / 2 + 0.13
    }
}

struct FoundryWorldView: UIViewRepresentable {
    let project: FoundryProject
    var mode: FoundryWorldMode = .orbit
    var reset = 0
    var focus: UUID? = nil
    var movement: CGPoint = .zero
    var step: CGPoint = .zero
    var stepSerial = 0
    var interactive = true
    var onSceneView: ((SCNView) -> Void)? = nil

    func makeCoordinator() -> FoundryWorldDriver {
        FoundryWorldDriver()
    }

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView(frame: .zero)
        view.backgroundColor = FoundryWorldCraft.color(0x1C1B20)
        view.antialiasingMode = .multisampling4X
        view.preferredFramesPerSecond = 60
        view.autoenablesDefaultLighting = false
        context.coordinator.attach(view)
        context.coordinator.update(from: self)
        DispatchQueue.main.async {
            onSceneView?(view)
        }
        return view
    }

    func updateUIView(_ uiView: SCNView, context: Context) {
        context.coordinator.update(from: self)
    }

    static func dismantleUIView(_ uiView: SCNView, coordinator: FoundryWorldDriver) {
        coordinator.stopMovement()
        uiView.isPlaying = false
        uiView.scene = nil
    }
}

@MainActor
final class FoundryWorldDriver: NSObject, UIGestureRecognizerDelegate {
    private weak var view: SCNView?
    private var builder: FoundryWorldBuilder?
    private var navigation = FoundryWorldNavigation()
    private var movement = CGPoint.zero
    private var resetSerial = 0
    private var stepSerial = 0
    private var displayLink: CADisplayLink?
    private var lastTime: CFTimeInterval?
    private var previousViewport = CGSize.zero

    func attach(_ view: SCNView) {
        self.view = view
        let pan = UIPanGestureRecognizer(target: self, action: #selector(pan(_:)))
        pan.maximumNumberOfTouches = 1
        pan.delegate = self
        view.addGestureRecognizer(pan)
        let pinch = UIPinchGestureRecognizer(target: self, action: #selector(pinch(_:)))
        pinch.delegate = self
        view.addGestureRecognizer(pinch)
    }

    func update(from model: FoundryWorldView) {
        guard let view else { return }
        let changedLocation = builder?.project.id != model.project.id || builder?.mode != model.mode || navigation.focus != model.focus
        let changedRooms = builder?.project.rooms != model.project.rooms
        if changedLocation || changedRooms {
            let newBuilder = FoundryWorldBuilder(project: model.project, mode: model.mode, focus: model.focus)
            builder = newBuilder
            if changedLocation || model.mode == .walk {
                navigation.reset(in: newBuilder, focus: model.focus)
            }
            view.scene = newBuilder.scene
            view.pointOfView = newBuilder.camera
            view.isPlaying = false
        }
        guard let builder else { return }
        if resetSerial != model.reset {
            resetSerial = model.reset
            navigation.reset(in: builder, focus: model.focus)
        }
        if stepSerial != model.stepSerial {
            stepSerial = model.stepSerial
            if model.interactive { navigation.step(model.step, elapsed: 0.30, in: builder) }
        }
        view.isUserInteractionEnabled = model.interactive
        let animatingWeather = model.mode == .walk && model.interactive && model.project.rooms.contains { $0.weather == .rain || $0.weather == .snow }
        if view.isPlaying != animatingWeather { view.isPlaying = animatingWeather }
        navigation.apply(to: builder, viewport: view.bounds.size)
        movement = model.interactive ? model.movement : .zero
        if model.mode == .walk && movement != .zero {
            startMovement()
        } else {
            stopMovement()
        }
        installViewportAfterLayout()
    }

    private func installViewportAfterLayout() {
        DispatchQueue.main.async { [weak self] in
            guard let self, let builder, let viewport = view?.bounds.size, previousViewport != viewport else { return }
            previousViewport = viewport
            navigation.apply(to: builder, viewport: viewport)
        }
    }

    private func startMovement() {
        guard displayLink == nil else { return }
        let link = CADisplayLink(target: self, selector: #selector(tick(_:)))
        link.add(to: .main, forMode: .common)
        displayLink = link
    }

    func stopMovement() {
        displayLink?.invalidate()
        displayLink = nil
        lastTime = nil
    }

    @objc private func tick(_ link: CADisplayLink) {
        guard let builder else { return }
        let elapsed = min(0.055, max(0, link.timestamp - (lastTime ?? link.timestamp)))
        lastTime = link.timestamp
        navigation.step(movement, elapsed: elapsed, in: builder)
        navigation.apply(to: builder)
    }

    @objc private func pan(_ sender: UIPanGestureRecognizer) {
        guard let view, let builder, sender.state == .changed else { return }
        let delta = sender.translation(in: view)
        navigation.drag(delta, mode: builder.mode)
        sender.setTranslation(.zero, in: view)
        navigation.apply(to: builder, viewport: view.bounds.size)
    }

    @objc private func pinch(_ sender: UIPinchGestureRecognizer) {
        guard let view, let builder, builder.mode == .orbit, sender.state == .changed else { return }
        navigation.pinch(sender.scale)
        sender.scale = 1
        navigation.apply(to: builder, viewport: view.bounds.size)
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        gestureRecognizer.view === otherGestureRecognizer.view
    }
}

@MainActor
enum FoundryWorldSnapshot {
    static func render(project: FoundryProject, size: CGSize, mode: FoundryWorldMode = .orbit) -> UIImage? {
        guard size.width > 0, size.height > 0, let device = MTLCreateSystemDefaultDevice() else { return nil }
        let renderer = SCNRenderer(device: device, options: nil)
        let builder = FoundryWorldBuilder(project: project, mode: mode, focus: nil)
        var navigation = FoundryWorldNavigation()
        navigation.reset(in: builder, focus: nil)
        navigation.apply(to: builder, viewport: size)
        renderer.scene = builder.scene
        renderer.pointOfView = builder.camera
        let image = renderer.snapshot(atTime: 0, with: size, antialiasingMode: .multisampling4X)
        guard image.size.width > 0 else { return nil }
        return image
    }
}
