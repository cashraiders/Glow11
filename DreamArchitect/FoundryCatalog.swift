import Foundation

enum FoundryCategory: String, FoundryChoice {
    case seating, surfaces, storage, lighting, decor, greenery

    var title: String {
        switch self {
        case .seating: "Seating"
        case .surfaces: "Surfaces"
        case .storage: "Storage"
        case .lighting: "Lighting"
        case .decor: "Decor"
        case .greenery: "Greenery"
        }
    }

    var symbol: String {
        switch self {
        case .seating: "chair.lounge"
        case .surfaces: "table.furniture"
        case .storage: "cabinet"
        case .lighting: "lamp.floor"
        case .decor: "sparkles"
        case .greenery: "leaf"
        }
    }
}

enum FoundryOccupancy {
    case furniture, textile, overhead
}

enum FoundryForm: String, FoundryChoice {
    case sofa, chair, bench, stool, diningTable, sideTable, coffeeTable, desk, bed, console, shelf, cabinet
    case wardrobe, plinth, planter, tree, floorLamp, pendant, tableLamp, rug, screen, sculpture, vase, bowl
    case ottoman, mirror, picture, bookStack, coatStand, fireplace

    var title: String {
        switch self {
        case .sofa: "Lounge Sofa"
        case .chair: "Club Chair"
        case .bench: "Entry Bench"
        case .stool: "Counter Stool"
        case .diningTable: "Dining Table"
        case .sideTable: "Side Table"
        case .coffeeTable: "Coffee Table"
        case .desk: "Writing Desk"
        case .bed: "Platform Bed"
        case .console: "Low Console"
        case .shelf: "Open Bookshelf"
        case .cabinet: "Sideboard"
        case .wardrobe: "Wardrobe"
        case .plinth: "Gallery Plinth"
        case .planter: "Leaf Planter"
        case .tree: "Indoor Tree"
        case .floorLamp: "Floor Lamp"
        case .pendant: "Pendant Light"
        case .tableLamp: "Desk Lamp"
        case .rug: "Woven Rug"
        case .screen: "Room Screen"
        case .sculpture: "Abstract Sculpture"
        case .vase: "Floor Vase"
        case .bowl: "Display Bowl"
        case .ottoman: "Round Ottoman"
        case .mirror: "Leaning Mirror"
        case .picture: "Framed Print"
        case .bookStack: "Book Stack"
        case .coatStand: "Coat Stand"
        case .fireplace: "Freestanding Fireplace"
        }
    }

    var symbol: String {
        switch self {
        case .sofa: "sofa"
        case .chair: "chair.lounge"
        case .bench, .stool: "chair"
        case .diningTable, .coffeeTable, .sideTable, .console: "table.furniture"
        case .desk: "desk"
        case .bed: "bed.double"
        case .shelf: "books.vertical"
        case .cabinet, .wardrobe: "cabinet"
        case .plinth: "cube"
        case .planter: "leaf"
        case .tree: "tree"
        case .floorLamp: "lamp.floor"
        case .pendant: "lamp.ceiling"
        case .tableLamp: "lamp.desk"
        case .rug: "checkerboard.rectangle"
        case .screen: "rectangle.split.3x1"
        case .sculpture: "circle.hexagongrid"
        case .vase: "waterbottle"
        case .bowl: "circle.bottomhalf.filled"
        case .ottoman: "cylinder"
        case .mirror: "oval.portrait"
        case .picture: "photo.artframe"
        case .bookStack: "books.vertical.fill"
        case .coatStand: "hanger"
        case .fireplace: "fireplace"
        }
    }

    var category: FoundryCategory {
        switch self {
        case .sofa, .chair, .bench, .stool, .ottoman, .bed: .seating
        case .diningTable, .sideTable, .coffeeTable, .desk: .surfaces
        case .console, .shelf, .cabinet, .wardrobe, .coatStand: .storage
        case .floorLamp, .pendant, .tableLamp: .lighting
        case .planter, .tree: .greenery
        default: .decor
        }
    }

    var dimensions: (width: Double, depth: Double, height: Double) {
        switch self {
        case .sofa: (2.24, 0.94, 0.87)
        case .chair: (0.83, 0.83, 0.85)
        case .bench: (1.58, 0.47, 0.48)
        case .stool: (0.41, 0.41, 0.69)
        case .diningTable: (1.76, 0.93, 0.75)
        case .sideTable: (0.48, 0.48, 0.54)
        case .coffeeTable: (1.12, 0.63, 0.39)
        case .desk: (1.33, 0.62, 0.75)
        case .bed: (1.70, 2.12, 0.88)
        case .console: (1.51, 0.38, 0.59)
        case .shelf: (1.13, 0.37, 1.87)
        case .cabinet: (1.41, 0.47, 0.89)
        case .wardrobe: (1.44, 0.59, 2.12)
        case .plinth: (0.51, 0.51, 0.95)
        case .planter: (0.55, 0.55, 0.96)
        case .tree: (0.76, 0.76, 2.02)
        case .floorLamp: (0.43, 0.43, 1.64)
        case .pendant: (0.63, 0.63, 0.55)
        case .tableLamp: (0.34, 0.34, 0.57)
        case .rug: (2.34, 1.62, 0.016)
        case .screen: (1.52, 0.40, 1.78)
        case .sculpture: (0.58, 0.54, 1.24)
        case .vase: (0.43, 0.43, 0.72)
        case .bowl: (0.47, 0.47, 0.21)
        case .ottoman: (0.65, 0.65, 0.45)
        case .mirror: (0.63, 0.29, 1.65)
        case .picture: (0.92, 0.26, 1.31)
        case .bookStack: (0.38, 0.27, 0.37)
        case .coatStand: (0.51, 0.51, 1.73)
        case .fireplace: (1.04, 0.43, 1.27)
        }
    }

    var occupancy: FoundryOccupancy {
        switch self {
        case .rug: .textile
        case .pendant: .overhead
        default: .furniture
        }
    }
}

struct FoundryCatalogItem: Equatable, Identifiable {
    let form: FoundryForm
    let finish: FoundryMaterial

    var id: String { "\(form.rawValue)-\(finish.rawValue)" }
    var name: String { "\(finish.title) \(form.title)" }
    var category: FoundryCategory { form.category }
    var width: Double { form.dimensions.width }
    var depth: Double { form.dimensions.depth }
    var height: Double { form.dimensions.height }
    var symbol: String { form.symbol }

    func matches(_ terms: [Substring]) -> Bool {
        let index = "\(name) \(category.title)".lowercased()
        return terms.allSatisfy { index.contains($0) }
    }
}

enum FoundryCatalog {
    static let items: [FoundryCatalogItem] = registeredVariants()
    private static let byID = Dictionary(uniqueKeysWithValues: items.map { ($0.id, $0) })
    static let fallback = FoundryCatalogItem(form: .plinth, finish: .sand)

    static func item(id: String) -> FoundryCatalogItem? { byID[id] }

    static func item(form: FoundryForm, finish: FoundryMaterial) -> FoundryCatalogItem {
        let id = "\(form.rawValue)-\(finish.rawValue)"
        return byID[id] ?? FoundryCatalogItem(form: form, finish: finish)
    }

    static func search(_ query: String, category: FoundryCategory? = nil) -> [FoundryCatalogItem] {
        let terms = query.lowercased().split(whereSeparator: \.isWhitespace)
        return items.filter { item in
            (category == nil || item.category == category) && item.matches(terms)
        }
    }
}
