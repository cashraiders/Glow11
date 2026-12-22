import Foundation

protocol FoundryChoice: CaseIterable, Identifiable, RawRepresentable, Codable, Hashable where RawValue == String {
    var title: String { get }
    var symbol: String { get }
}

extension FoundryChoice {
    var id: String { rawValue }
}

enum FoundryShape: String, FoundryChoice {
    case rectangle, lShape, octagon, gallery

    var title: String {
        switch self {
        case .rectangle: "Rectangle"
        case .lShape: "L-shaped"
        case .octagon: "Octagon"
        case .gallery: "Tapered gallery"
        }
    }

    var symbol: String {
        switch self {
        case .rectangle: "rectangle"
        case .lShape: "square.bottomhalf.filled"
        case .octagon: "octagon"
        case .gallery: "trapezoid.and.line.vertical"
        }
    }

    func outline(width: Double, depth: Double) -> [FoundryPoint] {
        let x = width / 2
        let z = depth / 2
        let coordinates: [(Double, Double)]
        switch self {
        case .rectangle:
            coordinates = [(-x, -z), (x, -z), (x, z), (-x, z)]
        case .lShape:
            coordinates = [(-x, -z), (x, -z), (x, z * 0.18), (-x * 0.14, z * 0.18), (-x * 0.14, z), (-x, z)]
        case .octagon:
            coordinates = [(-x * 0.62, -z), (x * 0.62, -z), (x, -z * 0.57), (x, z * 0.57),
                           (x * 0.62, z), (-x * 0.62, z), (-x, z * 0.57), (-x, -z * 0.57)]
        case .gallery:
            coordinates = [(-x * 0.63, -z), (x * 0.63, -z), (x, -z * 0.60), (x, z), (-x, z), (-x, -z * 0.60)]
        }
        return coordinates.map { FoundryPoint(x: $0.0, z: $0.1) }
    }
}

enum FoundryStyle: String, FoundryChoice {
    case brutalist, japandi, bauhaus, industrial, organic, desert

    var title: String { rawValue.capitalized }

    var symbol: String {
        switch self {
        case .brutalist: "cube.transparent"
        case .japandi: "leaf"
        case .bauhaus: "square.on.circle"
        case .industrial: "gearshape"
        case .organic: "waveform.path"
        case .desert: "sun.horizon"
        }
    }

    var floor: FoundryMaterial {
        switch self {
        case .brutalist: .slate
        case .japandi: .ash
        case .bauhaus: .walnut
        case .industrial: .charcoal
        case .organic: .oak
        case .desert: .travertine
        }
    }

    var wall: FoundryMaterial {
        switch self {
        case .brutalist: .concrete
        case .japandi: .linen
        case .bauhaus: .chalk
        case .industrial: .rust
        case .organic: .sand
        case .desert: .terracotta
        }
    }

    var accents: [FoundryMaterial] {
        switch self {
        case .brutalist: [.charcoal, .steel, .amber, .concrete, .chalk]
        case .japandi: [.ash, .linen, .sage, .teak, .walnut]
        case .bauhaus: [.indigo, .ochre, .terracotta, .steel, .cream]
        case .industrial: [.steel, .charcoal, .copper, .rust, .oak]
        case .organic: [.olive, .oak, .sage, .travertine, .linen]
        case .desert: [.terracotta, .ochre, .sand, .brass, .teak]
        }
    }

    var arrangement: [FoundryForm] {
        switch self {
        case .brutalist: [.sofa, .coffeeTable, .plinth, .sculpture, .floorLamp, .bench, .planter]
        case .japandi: [.bench, .sideTable, .planter, .screen, .rug, .vase, .floorLamp]
        case .bauhaus: [.sofa, .coffeeTable, .chair, .floorLamp, .cabinet, .sculpture, .picture]
        case .industrial: [.desk, .chair, .shelf, .floorLamp, .sideTable, .planter, .coatStand]
        case .organic: [.sofa, .rug, .coffeeTable, .planter, .floorLamp, .tree, .bowl]
        case .desert: [.bench, .diningTable, .stool, .planter, .vase, .ottoman, .plinth]
        }
    }

    var roomNames: [String] {
        switch self {
        case .brutalist: ["Concrete Atrium", "Shadow Court", "Monolith Room", "Angular Hall"]
        case .japandi: ["Quiet Study", "Paper Lantern Room", "Stillwater Lounge", "Cedar Alcove"]
        case .bauhaus: ["Color Study", "Primary Gallery", "Module House", "Form Salon"]
        case .industrial: ["Foundry Loft", "Iron Workshop", "Kiln Studio", "Brick Annex"]
        case .organic: ["Moss Retreat", "Canopy Room", "Softwood Lounge", "Fern Room"]
        case .desert: ["Sundown Court", "Ochre Gallery", "Dune Pavilion", "Terracotta Hall"]
        }
    }
}

enum FoundryLighting: String, FoundryChoice {
    case daylight, goldenHour, moonlight, studio

    var title: String {
        switch self {
        case .daylight: "Daylight"
        case .goldenHour: "Golden hour"
        case .moonlight: "Moonlight"
        case .studio: "Studio"
        }
    }

    var symbol: String {
        switch self {
        case .daylight: "sun.max"
        case .goldenHour: "sunset"
        case .moonlight: "moon.stars"
        case .studio: "lightbulb"
        }
    }
}

enum FoundryWeather: String, FoundryChoice {
    case clear, overcast, rain, snow, fog

    var title: String { rawValue.capitalized }

    var symbol: String {
        switch self {
        case .clear: "sun.max"
        case .overcast: "cloud"
        case .rain: "cloud.rain"
        case .snow: "snowflake"
        case .fog: "cloud.fog"
        }
    }
}

enum FoundryMaterial: String, FoundryChoice {
    case chalk, cream, linen, sand, travertine, concrete, slate, charcoal, basalt, oak, walnut, ash
    case teak, copper, brass, steel, rust, amber, ochre, olive, sage, indigo, terracotta, plum

    var title: String { rawValue.capitalized }

    var hex: UInt32 {
        switch self {
        case .chalk: 0xDAD7CB
        case .cream: 0xEDDEB8
        case .linen: 0xC6B696
        case .sand: 0xC2A17A
        case .travertine: 0xAB906D
        case .concrete: 0x827E76
        case .slate: 0x4C545A
        case .charcoal: 0x35312E
        case .basalt: 0x28282C
        case .oak: 0x9B673D
        case .walnut: 0x6A4234
        case .ash: 0xD2BD96
        case .teak: 0x9C5935
        case .copper: 0xBE7155
        case .brass: 0xBA9551
        case .steel: 0x8E9BA2
        case .rust: 0x84472E
        case .amber: 0xDC912F
        case .ochre: 0xD6A53D
        case .olive: 0x77754C
        case .sage: 0x899981
        case .indigo: 0x415575
        case .terracotta: 0xAD5B45
        case .plum: 0x754F67
        }
    }

    var metalness: Double {
        switch self {
        case .copper, .brass, .steel: 0.78
        case .rust: 0.3
        case .basalt, .slate: 0.05
        default: 0
        }
    }

    var roughness: Double {
        switch self {
        case .copper, .brass, .steel: 0.28
        case .travertine, .slate, .basalt, .oak, .walnut, .ash, .teak: 0.52
        case .amber, .ochre, .indigo, .plum: 0.62
        default: 0.84
        }
    }

    var symbol: String {
        switch self {
        case .copper, .brass, .steel, .rust: "circle.lefthalf.filled"
        case .oak, .walnut, .ash, .teak: "line.3.horizontal"
        case .travertine, .concrete, .slate, .basalt: "square.grid.3x3"
        default: "circle.fill"
        }
    }
}

struct FoundryPoint: Codable, Hashable, Sendable {
    var x: Double
    var z: Double

    static let zero = Self(x: 0, z: 0)

    var length: Double { hypot(x, z) }

    func distance(to other: Self) -> Double { (self - other).length }

    func dot(_ other: Self) -> Double { x * other.x + z * other.z }

    func cross(_ other: Self) -> Double { x * other.z - z * other.x }

    func rotated(by radians: Double) -> Self {
        let c = cos(radians)
        let s = sin(radians)
        return Self(x: x * c - z * s, z: x * s + z * c)
    }

    static func + (left: Self, right: Self) -> Self { Self(x: left.x + right.x, z: left.z + right.z) }

    static func - (left: Self, right: Self) -> Self { Self(x: left.x - right.x, z: left.z - right.z) }

    static func * (left: Self, right: Double) -> Self { Self(x: left.x * right, z: left.z * right) }
}

struct FoundryBounds: Equatable, Sendable {
    var minX: Double
    var maxX: Double
    var minZ: Double
    var maxZ: Double

    var width: Double { maxX - minX }
    var depth: Double { maxZ - minZ }
    var center: FoundryPoint { FoundryPoint(x: (minX + maxX) / 2, z: (minZ + maxZ) / 2) }

    init(points: [FoundryPoint]) {
        minX = points.map(\.x).min() ?? 0
        maxX = points.map(\.x).max() ?? 0
        minZ = points.map(\.z).min() ?? 0
        maxZ = points.map(\.z).max() ?? 0
    }
}

struct FoundryConnection: Equatable, Identifiable {
    var roomA: UUID
    var roomB: UUID
    var from: FoundryPoint
    var to: FoundryPoint
    var width: Double

    var id: String { "\(roomA.uuidString)-\(roomB.uuidString)" }
    var center: FoundryPoint { (from + to) * 0.5 }
    var length: Double { from.distance(to: to) }
}

struct FoundryPlacement: Codable, Equatable, Identifiable {
    var id: UUID = UUID()
    var catalogID: String
    var x: Double = 0
    var z: Double = 0
    var rotation: Double = 0

    var item: FoundryCatalogItem { FoundryCatalog.item(id: catalogID) ?? FoundryCatalog.fallback }

    var point: FoundryPoint {
        get { FoundryPoint(x: x, z: z) }
        set {
            x = newValue.x
            z = newValue.z
        }
    }

    func corners(clearance: Double = 0) -> [FoundryPoint] {
        let halfWidth = item.width / 2 + clearance
        let halfDepth = item.depth / 2 + clearance
        let points = [(-halfWidth, -halfDepth), (halfWidth, -halfDepth), (halfWidth, halfDepth), (-halfWidth, halfDepth)]
        return points.map { FoundryPoint(x: $0.0, z: $0.1).rotated(by: rotation * .pi / 180) + point }
    }

    func contains(_ point: FoundryPoint) -> Bool {
        let local = (point - self.point).rotated(by: -rotation * .pi / 180)
        return abs(local.x) <= item.width / 2 && abs(local.z) <= item.depth / 2
    }
}

struct FoundryRoom: Codable, Equatable, Identifiable {
    static let maxObjects = 80
    static let widthRange = 3.0...24.0
    static let depthRange = 3.0...24.0
    static let heightRange = 2.4...9.0

    var id: UUID = UUID()
    var name: String = "New Room"
    var x: Double = 0
    var z: Double = 0
    var width: Double = 8
    var depth: Double = 6
    var height: Double = 3.4
    var shape: FoundryShape = .rectangle
    var style: FoundryStyle = .brutalist
    var floor: FoundryMaterial = .slate
    var wall: FoundryMaterial = .concrete
    var lighting: FoundryLighting = .goldenHour
    var weather: FoundryWeather = .clear
    var objects: [FoundryPlacement] = []

    var origin: FoundryPoint {
        get { FoundryPoint(x: x, z: z) }
        set {
            x = newValue.x
            z = newValue.z
        }
    }

    var outline: [FoundryPoint] { shape.outline(width: width, depth: depth) }
    var worldOutline: [FoundryPoint] { outline.map { $0 + origin } }
    var bounds: FoundryBounds { FoundryBounds(points: outline) }
    var worldBounds: FoundryBounds { FoundryBounds(points: worldOutline) }

    var area: Double {
        abs(FoundryPlanGeometry.edges(outline).reduce(0) { $0 + $1.0.cross($1.1) }) / 2
    }

    func contains(_ point: FoundryPoint) -> Bool { FoundryPlanGeometry.contains(point, in: outline) }

    func object(at point: FoundryPoint) -> FoundryPlacement? {
        objects.reversed().first { $0.contains(point) }
    }

    func object(id: UUID) -> FoundryPlacement? { objects.first { $0.id == id } }

    func toLocal(_ point: FoundryPoint) -> FoundryPoint { point - origin }

    func toWorld(_ point: FoundryPoint) -> FoundryPoint { point + origin }

    fileprivate func openingRange(east: Bool, width: Double) -> ClosedRange<Double> {
        let wallX = east ? bounds.maxX : bounds.minX
        let side = outline.filter { abs($0.x - wallX) < FoundryPlanGeometry.epsilon }
        let minimum = side.map(\.z).min() ?? -depth / 2
        let maximum = side.map(\.z).max() ?? depth / 2
        let inset = min(width / 2 + 0.10, (maximum - minimum) / 2)
        return (z + minimum + inset)...(z + maximum - inset)
    }

    fileprivate func opening(east: Bool, preferredZ: Double, width: Double) -> FoundryPoint {
        let worldX = east ? worldBounds.maxX : worldBounds.minX
        let range = openingRange(east: east, width: width)
        return FoundryPoint(x: worldX, z: FoundryPlanGeometry.clamp(preferredZ, to: range, default: z))
    }

    mutating func applyStyle(_ style: FoundryStyle) {
        self.style = style
        floor = style.floor
        wall = style.wall
    }

    @discardableResult
    mutating func place(_ item: FoundryCatalogItem, near point: FoundryPoint? = nil) -> UUID? {
        guard objects.count < Self.maxObjects else { return nil }
        var placement = FoundryPlacement(catalogID: item.id)
        guard let location = availablePoint(for: placement, near: point ?? .zero) else { return nil }
        placement.point = location
        objects.append(placement)
        return placement.id
    }

    @discardableResult
    mutating func moveObject(_ id: UUID, to point: FoundryPoint) -> Bool {
        guard let index = objects.firstIndex(where: { $0.id == id }), point.x.isFinite, point.z.isFinite else { return false }
        var placement = objects[index]
        placement.point = point
        guard fits(placement) else { return false }
        objects[index] = placement
        return true
    }

    @discardableResult
    mutating func rotateObject(_ id: UUID, by degrees: Double) -> Bool {
        guard let index = objects.firstIndex(where: { $0.id == id }), degrees.isFinite else { return false }
        var placement = objects[index]
        placement.rotation = FoundryPlanGeometry.degrees(placement.rotation + degrees)
        guard fits(placement) else { return false }
        objects[index] = placement
        return true
    }

    mutating func removeObject(_ id: UUID) { objects.removeAll { $0.id == id } }

    func fits(_ placement: FoundryPlacement) -> Bool {
        guard placement.item.height <= height else { return false }
        let corners = placement.corners(clearance: 0.06)
        let outline = outline
        guard corners.allSatisfy({ FoundryPlanGeometry.contains($0, in: outline) }) else { return false }
        let walls = FoundryPlanGeometry.edges(outline)
        let footprint = FoundryPlanGeometry.edges(corners)
        guard footprint.allSatisfy({ a, b in
            FoundryPlanGeometry.contains((a + b) * 0.5, in: outline)
                && !walls.contains { FoundryPlanGeometry.crosses(a, b, $0.0, $0.1) }
        }) else { return false }
        return !objects.contains { other in
            other.id != placement.id && placement.item.form.occupancy == other.item.form.occupancy
                && FoundryPlanGeometry.overlaps(corners, other.corners())
        }
    }

    func availablePoint(for placement: FoundryPlacement, near desired: FoundryPoint) -> FoundryPoint? {
        var candidate = placement
        candidate.point = desired
        if fits(candidate) { return desired }
        for point in FoundryPlanGeometry.sampleCenters(near: desired, bounds: bounds) {
            candidate.point = point
            if fits(candidate) { return point }
        }
        return nil
    }

    mutating func normalize() {
        name = FoundryPlanGeometry.validName(name, fallback: "New Room")
        x = FoundryPlanGeometry.clamp(x, to: -100_000...100_000, default: 0)
        z = FoundryPlanGeometry.clamp(z, to: -100_000...100_000, default: 0)
        width = FoundryPlanGeometry.clamp(width, to: Self.widthRange, default: 8)
        depth = FoundryPlanGeometry.clamp(depth, to: Self.depthRange, default: 6)
        height = FoundryPlanGeometry.clamp(height, to: Self.heightRange, default: 3.4)
        let previous = objects.prefix(Self.maxObjects)
        objects = []
        var ids = Set<UUID>()
        for var object in previous where FoundryCatalog.item(id: object.catalogID) != nil {
            if !ids.insert(object.id).inserted { object.id = UUID() }
            object.rotation = FoundryPlanGeometry.degrees(object.rotation)
            if fits(object) {
                objects.append(object)
            } else if let point = availablePoint(for: object, near: object.point) {
                object.point = point
                objects.append(object)
            }
        }
    }
}

struct FoundryProject: Codable, Equatable, Identifiable {
    static let maxRooms = 16
    static let corridorGap = 1.65

    var id: UUID = UUID()
    var name: String
    var rooms: [FoundryRoom]
    var updatedAt: Date = Date()

    var bounds: FoundryBounds { FoundryBounds(points: rooms.flatMap(\.worldOutline)) }
    var area: Double { rooms.reduce(0) { $0 + $1.area } }
    var objectCount: Int { rooms.reduce(0) { $0 + $1.objects.count } }

    var connections: [FoundryConnection] {
        let groups = rooms.sorted { $0.x < $1.x }
        return zip(groups, groups.dropFirst()).map { first, second in
            let width = min(1.45, first.depth * 0.3, second.depth * 0.3)
            let z = (first.z + second.z) / 2
            let fromRange = first.openingRange(east: true, width: width)
            let toRange = second.openingRange(east: false, width: width)
            let lower = max(fromRange.lowerBound, toRange.lowerBound)
            let upper = min(fromRange.upperBound, toRange.upperBound)
            let preferredZ = lower <= upper ? FoundryPlanGeometry.clamp(z, to: lower...upper, default: z) : z
            return FoundryConnection(roomA: first.id, roomB: second.id,
                                     from: first.opening(east: true, preferredZ: preferredZ, width: width),
                                     to: second.opening(east: false, preferredZ: preferredZ, width: width), width: width)
        }
    }

    func room(id: UUID) -> FoundryRoom? { rooms.first { $0.id == id } }

    func room(at point: FoundryPoint) -> FoundryRoom? { rooms.first { $0.contains($0.toLocal(point)) } }

    @discardableResult
    mutating func appendAdjacent(_ room: FoundryRoom, after roomID: UUID? = nil) -> UUID {
        guard rooms.count < Self.maxRooms else { return rooms.last?.id ?? room.id }
        var room = room
        if rooms.contains(where: { $0.id == room.id }) { room.id = UUID() }
        room.normalize()
        let sorted = rooms.sorted { $0.x < $1.x }
        if let source = roomID.flatMap({ self.room(id: $0) }) ?? sorted.last {
            room.x = source.worldBounds.maxX + Self.corridorGap - room.bounds.minX
            room.z = source.z
            if let next = sorted.firstIndex(where: { $0.x > source.x }) {
                let offset = room.worldBounds.maxX + Self.corridorGap - sorted[next].worldBounds.minX
                if offset > 0 {
                    let shifted = Set(sorted[next...].map(\.id))
                    for index in rooms.indices where shifted.contains(rooms[index].id) { rooms[index].x += offset }
                }
            }
        } else {
            room.origin = .zero
        }
        rooms.append(room)
        updatedAt = Date()
        return room.id
    }

    mutating func removeRoom(_ id: UUID) {
        guard rooms.count > 1, rooms.contains(where: { $0.id == id }) else { return }
        let prior = rooms.sorted { $0.x < $1.x }
        if let index = prior.firstIndex(where: { $0.id == id }), index > 0, index < prior.count - 1 {
            let removedSpan = prior[index + 1].worldBounds.minX - prior[index - 1].worldBounds.maxX - Self.corridorGap
            let shifted = Set(prior[(index + 1)...].map(\.id))
            for index in rooms.indices where shifted.contains(rooms[index].id) { rooms[index].x -= max(0, removedSpan) }
        }
        rooms.removeAll { $0.id == id }
        updatedAt = Date()
    }

    @discardableResult
    mutating func moveRoom(_ id: UUID, by offset: Int) -> Bool {
        var sequence = rooms.indices.sorted { rooms[$0].x < rooms[$1].x }
        guard offset != 0, let source = sequence.firstIndex(where: { rooms[$0].id == id }) else { return false }
        let (destination, overflow) = source.addingReportingOverflow(offset)
        guard !overflow, sequence.indices.contains(destination) else { return false }
        var westEdge = rooms[sequence[0]].worldBounds.minX
        let moving = sequence.remove(at: source)
        sequence.insert(moving, at: destination)
        for index in sequence {
            let bounds = rooms[index].bounds
            rooms[index].x = westEdge - bounds.minX
            westEdge += bounds.width + Self.corridorGap
        }
        rooms = sequence.map { rooms[$0] }
        updatedAt = Date()
        return true
    }

    mutating func normalize() {
        name = FoundryPlanGeometry.validName(name, fallback: "Untitled Space")
        rooms = Array(rooms.prefix(Self.maxRooms))
        if rooms.isEmpty { rooms = [FoundryRoom()] }
        var known = Set<UUID>()
        for index in rooms.indices {
            if !known.insert(rooms[index].id).inserted { rooms[index].id = UUID() }
            rooms[index].normalize()
        }
        var lastEdge: Double?
        let indices = rooms.indices.sorted { rooms[$0].x < rooms[$1].x }
        for index in indices {
            if let lastEdge {
                let minimum = lastEdge + Self.corridorGap
                if rooms[index].worldBounds.minX < minimum { rooms[index].x = minimum - rooms[index].bounds.minX }
            }
            lastEdge = rooms[index].worldBounds.maxX
        }
    }
}
