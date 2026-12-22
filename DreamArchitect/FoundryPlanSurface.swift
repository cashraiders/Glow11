import SwiftUI

struct FoundryPlanProjection {
    let center: FoundryPoint
    let scale: Double
    let midpoint: CGPoint

    init(bounds: FoundryBounds, size: CGSize, padding: CGFloat, zoom: CGFloat = 1, offset: CGSize = .zero) {
        center = bounds.center
        let width = max(Double(size.width - padding * 2), 1)
        let height = max(Double(size.height - padding * 2), 1)
        scale = max(0.01, min(width / max(bounds.width, 1), height / max(bounds.depth, 1)) * Double(zoom))
        midpoint = CGPoint(x: size.width / 2 + offset.width, y: size.height / 2 + offset.height)
    }

    func position(_ point: FoundryPoint) -> CGPoint {
        CGPoint(x: midpoint.x + (point.x - center.x) * scale, y: midpoint.y + (point.z - center.z) * scale)
    }

    func world(_ position: CGPoint) -> FoundryPoint {
        FoundryPoint(x: (position.x - midpoint.x) / scale + center.x, z: (position.y - midpoint.y) / scale + center.z)
    }

    func polygon(_ points: [FoundryPoint]) -> Path {
        var path = Path()
        guard let first = points.first else { return path }
        path.move(to: position(first))
        for point in points.dropFirst() { path.addLine(to: position(point)) }
        path.closeSubpath()
        return path
    }
}

struct FoundryPlanMiniature: View {
    let project: FoundryProject

    var body: some View {
        Canvas { context, size in
            let transform = FoundryPlanProjection(bounds: project.bounds, size: size, padding: 5)
            for room in project.rooms {
                let path = transform.polygon(room.worldOutline)
                context.fill(path, with: .color(FoundryInk.hex(room.floor.hex).opacity(0.40)))
                context.stroke(path, with: .color(FoundryInk.gold.opacity(0.72)), lineWidth: 1)
                for object in room.objects {
                    let footprint = transform.polygon(object.corners().map(room.toWorld))
                    context.fill(footprint, with: .color(FoundryInk.hex(object.item.finish.hex).opacity(0.82)))
                }
            }
        }
        .background(FoundryInk.raised, in: RoundedRectangle(cornerRadius: 8))
        .accessibilityHidden(true)
    }
}

struct FoundryPlanEditorCanvas: View {
    private struct FoundryDragTarget {
        let room: UUID
        let placement: FoundryPlacement
        let start: FoundryPoint
    }

    let project: FoundryProject
    let selectedRoom: UUID?
    let selectedObject: UUID?
    let reset: Int
    let select: (UUID, UUID?) -> Void
    let move: (UUID, UUID, FoundryPoint) -> Void
    @AppStorage(FoundryStudioSettings.gridKey) private var showGrid = true
    @AppStorage(FoundryStudioSettings.feetKey) private var useFeet = false
    @State private var zoom: CGFloat = 1
    @State private var offset: CGSize = .zero
    @State private var movement: CGSize = .zero
    @State private var target: FoundryDragTarget?
    @State private var preview: FoundryPlacement?
    @GestureState private var pinch: CGFloat = 1

    var body: some View {
        GeometryReader { proxy in
            let projection = FoundryPlanProjection(bounds: project.bounds, size: proxy.size, padding: 34, zoom: clampedZoom(zoom * pinch), offset: combinedOffset)
            Canvas { context, size in draw(context: context, size: size, projection: projection) }
                .background(FoundryInk.background)
                .contentShape(Rectangle())
                .gesture(drag(projection: projection))
                .simultaneousGesture(magnify)
                .overlay(alignment: .topTrailing) { zoomControls }
                .overlay(alignment: .bottomLeading) { scaleIndicator(projection: projection) }
                .clipped()
                .accessibilityLabel("Editable floor plan")
                .accessibilityHint("Select a room or object in the project controls for accessible editing.")
        }
        .onChange(of: reset) { _, _ in resetView() }
    }

    private var combinedOffset: CGSize {
        CGSize(width: offset.width + movement.width, height: offset.height + movement.height)
    }

    private var zoomControls: some View {
        VStack(spacing: 5) {
            FoundryRoundButton(symbol: "plus.magnifyingglass", label: "Zoom in", diameter: 40) { zoom = clampedZoom(zoom * 1.33) }
            FoundryRoundButton(symbol: "minus.magnifyingglass", label: "Zoom out", diameter: 40) { zoom = clampedZoom(zoom / 1.33) }
            FoundryRoundButton(symbol: "viewfinder", label: "Fit plan", diameter: 40) { resetView() }
        }
        .padding(9)
    }

    private func scaleIndicator(projection: FoundryPlanProjection) -> some View {
        let meters: Double = projection.scale < 20 ? 2 : 1
        return VStack(alignment: .leading, spacing: 3) {
            Rectangle().fill(FoundryInk.muted).frame(width: meters * projection.scale, height: 1)
            Text(FoundryStudioSettings.length(meters, useFeet: useFeet))
                .font(FoundryType.micro(9)).foregroundStyle(FoundryInk.muted)
        }
        .padding(9)
        .allowsHitTesting(false)
    }

    private func drag(projection: FoundryPlanProjection) -> some Gesture {
        DragGesture(minimumDistance: 0, coordinateSpace: .local)
            .onChanged { value in
                if target == nil, movement == .zero {
                    let start = projection.world(value.startLocation)
                    if let room = project.room(at: start), let object = room.object(at: room.toLocal(start)) {
                        target = FoundryDragTarget(room: room.id, placement: object, start: start)
                        select(room.id, object.id)
                    }
                }
                if let target {
                    var placement = target.placement
                    placement.point = target.placement.point + projection.world(value.location) - target.start
                    preview = placement
                } else if hypot(value.translation.width, value.translation.height) >= 5 {
                    movement = value.translation
                }
            }
            .onEnded { value in
                if let target, let preview, hypot(value.translation.width, value.translation.height) >= 5 {
                    move(target.room, target.placement.id, preview.point)
                } else if movement != .zero {
                    offset = combinedOffset
                } else if target == nil {
                    let point = projection.world(value.location)
                    if let room = project.room(at: point) { select(room.id, nil) }
                }
                movement = .zero
                target = nil
                preview = nil
            }
    }

    private var magnify: some Gesture {
        MagnifyGesture()
            .updating($pinch) { value, state, _ in state = value.magnification }
            .onEnded { value in zoom = clampedZoom(zoom * value.magnification) }
    }

    private func clampedZoom(_ value: CGFloat) -> CGFloat {
        min(max(value, 0.65), 7)
    }

    private func resetView() {
        zoom = 1
        offset = .zero
        movement = .zero
    }

    private func draw(context: GraphicsContext, size: CGSize, projection: FoundryPlanProjection) {
        if showGrid { drawGrid(context: context, size: size, projection: projection) }
        for connection in project.connections {
            var route = Path()
            route.move(to: projection.position(connection.from))
            route.addLine(to: projection.position(connection.to))
            context.stroke(route, with: .color(FoundryInk.tint), style: StrokeStyle(lineWidth: connection.width * projection.scale, lineCap: .square))
            context.stroke(route, with: .color(FoundryInk.gold.opacity(0.65)), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))
        }
        for room in project.rooms { drawRoom(room, context: context, projection: projection) }
    }

    private func drawGrid(context: GraphicsContext, size: CGSize, projection: FoundryPlanProjection) {
        let spacing = max(10, projection.scale / (projection.scale > 38 ? 2 : 1))
        let zero = projection.position(FoundryPoint(x: 0, z: 0))
        var grid = Path()
        let xStart = zero.x.truncatingRemainder(dividingBy: spacing) - spacing
        let yStart = zero.y.truncatingRemainder(dividingBy: spacing) - spacing
        for x in stride(from: xStart, through: size.width, by: spacing) {
            grid.move(to: CGPoint(x: x, y: 0))
            grid.addLine(to: CGPoint(x: x, y: size.height))
        }
        for y in stride(from: yStart, through: size.height, by: spacing) {
            grid.move(to: CGPoint(x: 0, y: y))
            grid.addLine(to: CGPoint(x: size.width, y: y))
        }
        context.stroke(grid, with: .color(FoundryInk.stroke.opacity(0.47)), lineWidth: 0.5)
    }

    private func drawRoom(_ room: FoundryRoom, context: GraphicsContext, projection: FoundryPlanProjection) {
        let active = room.id == selectedRoom
        let outline = projection.polygon(room.worldOutline)
        context.fill(outline, with: .color(FoundryInk.hex(room.floor.hex).opacity(active ? 0.30 : 0.19)))
        context.stroke(outline, with: .color(active ? FoundryInk.gold : FoundryInk.muted), style: StrokeStyle(lineWidth: active ? 2 : 1, lineJoin: .round))
        let objects = room.objects.sorted { a, b in a.item.form.occupancy == .textile && b.item.form.occupancy != .textile }
        for object in objects {
            let item = preview?.id == object.id ? preview ?? object : object
            let footprint = projection.polygon(item.corners().map(room.toWorld))
            let overlay = item.id == selectedObject ? FoundryInk.orange : FoundryInk.hex(item.item.finish.hex)
            context.fill(footprint, with: .color(overlay.opacity(item.item.form.occupancy == .textile ? 0.23 : 0.65)))
            context.stroke(footprint, with: .color(item.id == selectedObject ? FoundryInk.gold : FoundryInk.paper.opacity(0.46)), lineWidth: item.id == selectedObject ? 2 : 0.7)
            if item.item.width * projection.scale > 19 && item.item.depth * projection.scale > 15 {
                context.draw(Text(Image(systemName: item.item.symbol)).font(.system(size: 9, weight: .medium)).foregroundStyle(FoundryInk.paper), at: projection.position(room.toWorld(item.point)))
            }
        }
        if room.width * projection.scale > 80 {
            let label = projection.position(FoundryPoint(x: room.origin.x, z: room.worldBounds.maxZ))
            context.draw(Text(room.name).font(FoundryType.body(11, weight: .semibold)).foregroundStyle(FoundryInk.paper), at: CGPoint(x: label.x, y: label.y + 12))
        }
    }
}
