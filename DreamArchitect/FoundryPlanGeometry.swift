import Foundation

enum FoundryPlanGeometry {
    static let epsilon = 0.00001

    static func edges(_ polygon: [FoundryPoint]) -> [(FoundryPoint, FoundryPoint)] {
        guard let first = polygon.first else { return [] }
        return Array(zip(polygon, Array(polygon.dropFirst()) + [first]))
    }

    static func contains(_ point: FoundryPoint, in polygon: [FoundryPoint]) -> Bool {
        guard point.x.isFinite, point.z.isFinite else { return false }
        var inside = false
        for (start, end) in edges(polygon) {
            if isOnSegment(point, from: start, to: end) { return true }
            if (start.z > point.z) != (end.z > point.z) {
                let crossing = start.x + (end.x - start.x) * (point.z - start.z) / (end.z - start.z)
                if point.x < crossing { inside.toggle() }
            }
        }
        return inside
    }

    static func isOnSegment(_ point: FoundryPoint, from start: FoundryPoint, to end: FoundryPoint) -> Bool {
        let line = end - start
        let offset = point - start
        if line.length < epsilon { return offset.length < epsilon }
        let projection = offset.dot(line)
        return abs(offset.cross(line)) < epsilon && projection >= -epsilon && projection <= line.dot(line) + epsilon
    }

    static func crosses(_ a: FoundryPoint, _ b: FoundryPoint, _ c: FoundryPoint, _ d: FoundryPoint) -> Bool {
        let segmentA = b - a
        let segmentB = d - c
        return opposite(segmentA.cross(c - a), segmentA.cross(d - a))
            && opposite(segmentB.cross(a - c), segmentB.cross(b - c))
    }

    static func opposite(_ first: Double, _ second: Double) -> Bool {
        (first > epsilon && second < -epsilon) || (first < -epsilon && second > epsilon)
    }

    static func overlaps(_ first: [FoundryPoint], _ second: [FoundryPoint]) -> Bool {
        let sides = edges(first) + edges(second)
        return sides.allSatisfy { start, end in
            let side = end - start
            let normal = FoundryPoint(x: -side.z, z: side.x)
            let firstRange = projection(first, on: normal)
            let secondRange = projection(second, on: normal)
            return firstRange.upperBound > secondRange.lowerBound + epsilon
                && secondRange.upperBound > firstRange.lowerBound + epsilon
        }
    }

    static func projection(_ points: [FoundryPoint], on axis: FoundryPoint) -> ClosedRange<Double> {
        let projections = points.map { $0.dot(axis) }
        return (projections.min() ?? 0)...(projections.max() ?? 0)
    }

    static func sampleCenters(near requested: FoundryPoint, bounds: FoundryBounds) -> [FoundryPoint] {
        let desired = FoundryPoint(x: clamp(requested.x, to: bounds.minX...bounds.maxX, default: bounds.center.x),
                                   z: clamp(requested.z, to: bounds.minZ...bounds.maxZ, default: bounds.center.z))
        let spacing = max(0.28, max(bounds.width, bounds.depth) / 38)
        var grid: [FoundryPoint] = []
        for x in stride(from: bounds.minX + spacing / 2, to: bounds.maxX, by: spacing) {
            for z in stride(from: bounds.minZ + spacing / 2, to: bounds.maxZ, by: spacing) {
                grid.append(FoundryPoint(x: x, z: z))
            }
        }
        return [desired] + grid.sorted { ($0 - desired).dot($0 - desired) < ($1 - desired).dot($1 - desired) }
    }

    static func clamp(_ value: Double, to range: ClosedRange<Double>, default fallback: Double) -> Double {
        guard value.isFinite else { return fallback }
        return max(range.lowerBound, min(value, range.upperBound))
    }

    static func degrees(_ value: Double) -> Double {
        guard value.isFinite else { return 0 }
        let angle = value.truncatingRemainder(dividingBy: 360)
        return angle < 0 ? angle + 360 : angle
    }

    static func validName(_ value: String, fallback: String) -> String {
        let name = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? fallback : String(name.prefix(80))
    }
}

private struct FoundrySeedStream {
    private var state: UInt64

    init(seed: UInt32) { state = UInt64(seed) }

    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58476D1CE4E5B9
        value = (value ^ (value >> 27)) &* 0x94D049BB133111EB
        return value ^ (value >> 31)
    }

    mutating func choose<T>(_ choices: [T]) -> T {
        choices[Int(next() % UInt64(choices.count))]
    }

    mutating func step(_ range: ClosedRange<Int>, scale: Double = 1) -> Double {
        Double(range.lowerBound + Int(next() % UInt64(range.count))) / scale
    }

    mutating func identifier() -> UUID {
        let high = next()
        let low = next()
        func byte(_ value: UInt64, _ shift: Int) -> UInt8 { UInt8(truncatingIfNeeded: value >> shift) }
        return UUID(uuid: (
            byte(high, 56), byte(high, 48), byte(high, 40), byte(high, 32), byte(high, 24), byte(high, 16),
            (byte(high, 8) & 0x0F) | 0x40, byte(high, 0), (byte(low, 56) & 0x3F) | 0x80,
            byte(low, 48), byte(low, 40), byte(low, 32), byte(low, 24), byte(low, 16), byte(low, 8), byte(low, 0)
        ))
    }
}

private struct FoundryRoomBuilder {
    private var draft: FoundryRoom

    init(id: UUID = UUID(), name: String, shape: FoundryShape = .rectangle) {
        draft = FoundryRoom(id: id, name: name, shape: shape)
    }

    mutating func configureShell(width: Double, depth: Double, height: Double, shape: FoundryShape) {
        draft.width = width
        draft.depth = depth
        draft.height = height
        draft.shape = shape
    }

    mutating func applyStyle(_ style: FoundryStyle) {
        draft.applyStyle(style)
    }

    mutating func setAtmosphere(lighting: FoundryLighting, weather: FoundryWeather) {
        draft.lighting = lighting
        draft.weather = weather
    }

    mutating func place(_ placement: FoundryPlacement, near anchor: FoundryPoint) {
        let target = FoundryPoint(x: draft.width * anchor.x, z: draft.depth * anchor.z)
        guard let point = draft.availablePoint(for: placement, near: target) else { return }
        var object = placement
        object.point = point
        draft.objects.append(object)
    }

    func build() -> FoundryRoom { draft }
}

enum FoundryGenerator {
    static func generate(seed: UInt32 = UInt32.random(in: .min ... .max), style: FoundryStyle? = nil,
                         shape: FoundryShape? = nil, roomCount: Int = 1) -> FoundryProject {
        var random = FoundrySeedStream(seed: seed)
        let first = room(seed: UInt32(truncatingIfNeeded: random.next()), style: style, shape: shape)
        var project = FoundryProject(id: random.identifier(), name: first.name, rooms: [first])
        let count = max(1, min(FoundryProject.maxRooms, roomCount))
        for _ in 1..<count {
            project.appendAdjacent(room(seed: UInt32(truncatingIfNeeded: random.next()), style: style))
        }
        return project
    }

    static func room(seed: UInt32 = UInt32.random(in: .min ... .max), style: FoundryStyle? = nil,
                     shape: FoundryShape? = nil) -> FoundryRoom {
        var random = FoundrySeedStream(seed: seed)
        let style = style ?? random.choose(FoundryStyle.allCases)
        var builder = FoundryRoomBuilder(id: random.identifier(), name: random.choose(style.roomNames))
        builder.configureShell(
            width: random.step(60...112, scale: 10),
            depth: random.step(56...89, scale: 10),
            height: random.step(30...47, scale: 10),
            shape: shape ?? random.choose(FoundryShape.allCases)
        )
        builder.applyStyle(style)
        builder.setAtmosphere(
            lighting: random.choose(FoundryLighting.allCases),
            weather: random.choose([.clear, .clear, .overcast, .rain, .fog, .snow])
        )
        furnish(&builder, style: style, using: &random)
        return builder.build()
    }

    static func blank(name: String = "New Room", style: FoundryStyle = .brutalist,
                      shape: FoundryShape = .rectangle) -> FoundryRoom {
        var builder = FoundryRoomBuilder(name: name, shape: shape)
        builder.applyStyle(style)
        return builder.build()
    }

    private static func furnish(_ builder: inout FoundryRoomBuilder, style: FoundryStyle, using random: inout FoundrySeedStream) {
        let anchors = [(-0.15, -0.33), (-0.14, -0.14), (0.32, -0.32), (0.30, -0.14),
                       (-0.31, 0.25), (0.23, 0.30), (-0.34, -0.30)]
        for (index, form) in style.arrangement.enumerated() {
            let finish = random.choose(style.accents)
            let item = FoundryCatalog.item(form: form, finish: finish)
            let anchor = anchors[index % anchors.count]
            let object = FoundryPlacement(id: random.identifier(), catalogID: item.id, rotation: index == 2 ? 90 : 0)
            builder.place(object, near: FoundryPoint(x: anchor.0, z: anchor.1))
        }
    }

    static func example(seed: UInt32, name: String, style: FoundryStyle, shape: FoundryShape,
                        lighting: FoundryLighting, weather: FoundryWeather, rooms: Int = 1) -> FoundryProject {
        var project = generate(seed: seed, style: style, shape: shape, roomCount: rooms)
        project.name = name
        project.updatedAt = Date(timeIntervalSince1970: 1_767_225_600 + Double(seed))
        for index in project.rooms.indices {
            project.rooms[index].lighting = lighting
            project.rooms[index].weather = weather
        }
        return project
    }
}

extension FoundryProject {
    static let showcase: [FoundryProject] = [
        FoundryGenerator.example(seed: 114, name: "Outlook House", style: .brutalist, shape: .rectangle,
                                 lighting: .goldenHour, weather: .clear, rooms: 2),
        FoundryGenerator.example(seed: 517, name: "Stillwater Study", style: .japandi, shape: .lShape,
                                 lighting: .daylight, weather: .rain),
        FoundryGenerator.example(seed: 413, name: "Ochre Gallery", style: .desert, shape: .octagon,
                                 lighting: .goldenHour, weather: .overcast)
    ]
}
