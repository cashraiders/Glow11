import SceneKit
import UIKit

@MainActor
struct FoundryWorldObjectBuilder {
    let item: FoundryCatalogItem
    let node = SCNNode()

    private var w: Double { item.width }
    private var d: Double { item.depth }
    private var h: Double { item.height }
    private var minSide: Double { min(w, d) }
    private var main: SCNMaterial { FoundryWorldCraft.finish(item.finish) }
    private var shadow: SCNMaterial { FoundryWorldCraft.finish(item.finish, tone: 0.63) }
    private var trim: SCNMaterial { FoundryWorldCraft.finish(item.finish, tone: 1.26) }
    private var wood: SCNMaterial { FoundryWorldCraft.finish(.walnut) }
    private var frame: SCNMaterial { FoundryWorldCraft.finish(.charcoal) }
    private var cream: SCNMaterial { FoundryWorldCraft.finish(.cream) }
    private var gold: SCNMaterial { FoundryWorldCraft.finish(.brass) }

    func build() -> SCNNode {
        node.name = item.name
        switch item.form {
        case .sofa: sofa()
        case .chair: chair()
        case .bench: bench()
        case .stool: stool()
        case .diningTable: table(apron: true)
        case .sideTable: pedestalTable()
        case .coffeeTable: table(apron: false)
        case .desk: desk()
        case .bed: bed()
        case .console: console()
        case .shelf: shelf()
        case .cabinet: cabinet(tall: false)
        case .wardrobe: cabinet(tall: true)
        case .plinth: plinth()
        case .planter: plant(tall: false)
        case .tree: plant(tall: true)
        case .floorLamp: lamp(onTable: false)
        case .pendant: pendant()
        case .tableLamp: lamp(onTable: true)
        case .rug: rug()
        case .screen: screen()
        case .sculpture: sculpture()
        case .vase: vase()
        case .bowl: bowl()
        case .ottoman: ottoman()
        case .mirror: mirror()
        case .picture: picture()
        case .bookStack: books()
        case .coatStand: coatStand()
        case .fireplace: fireplace()
        }
        return node
    }

    private func slab(
        _ material: SCNMaterial,
        width: Double,
        height: Double,
        depth: Double,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0,
        rounding: Double = 0
    ) {
        FoundryWorldCraft.box(
            node, material, width: width, height: height, depth: depth,
            x: x, y: y, z: z, radius: min(rounding, min(width, min(height, depth)) * 0.38)
        )
    }

    private func post(_ material: SCNMaterial, radius: Double, height: Double, x: Double = 0, y: Double, z: Double = 0) {
        FoundryWorldCraft.cylinder(node, material, radius: radius, height: height, x: x, y: y, z: z)
    }

    private func bulge(_ material: SCNMaterial, radius: Double, x: Double = 0, y: Double, z: Double = 0, scale: (Double, Double, Double) = (1, 1, 1)) {
        FoundryWorldCraft.sphere(node, material, radius: radius, x: x, y: y, z: z, scale: scale)
    }

    private func taper(_ material: SCNMaterial, top: Double, bottom: Double, height: Double, y: Double) {
        FoundryWorldCraft.cone(node, material, top: top, bottom: bottom, height: height, y: y)
    }

    private func pairedLegs(height: Double, thickness: Double, span: Double = 0.82, material: SCNMaterial) {
        for x in [-w * span / 2, w * span / 2] {
            for z in [-d * span / 2, d * span / 2] {
                slab(material, width: thickness, height: height, depth: thickness, x: x, y: height / 2, z: z, rounding: 0.009)
            }
        }
    }

    private func sofa() {
        let cushionCount = w >= 2.45 ? 3 : 2
        let cushionWidth = w * 0.81 / Double(cushionCount)
        pairedLegs(height: h * 0.18, thickness: 0.08, material: wood)
        slab(shadow, width: w, height: h * 0.27, depth: d, y: h * 0.27, rounding: 0.07)
        slab(main, width: w, height: h * 0.69, depth: d * 0.27, y: h * 0.65, z: -d * 0.36, rounding: 0.10)
        for side in [-1.0, 1.0] {
            slab(main, width: w * 0.09, height: h * 0.52, depth: d, x: w * 0.455 * side, y: h * 0.48, rounding: 0.08)
        }
        for index in 0..<cushionCount {
            let x = -w * 0.405 + (Double(index) + 0.5) * cushionWidth
            slab(trim, width: cushionWidth * 0.985, height: h * 0.18, depth: d * 0.71, x: x, y: h * 0.43, z: d * 0.09, rounding: 0.06)
            slab(main, width: cushionWidth * 0.982, height: h * 0.49, depth: d * 0.22, x: x, y: h * 0.68, z: -d * 0.22, rounding: 0.066)
        }
        let pillow = FoundryWorldCraft.finish(w > 2.3 ? .ochre : .linen)
        slab(pillow, width: w * 0.18, height: h * 0.37, depth: d * 0.19, x: w * 0.29, y: h * 0.69, z: -d * 0.08, rounding: 0.05)
    }

    private func chair() {
        let seat = h * 0.49
        pairedLegs(height: seat, thickness: minSide * 0.092, material: wood)
        slab(main, width: w, height: h * 0.14, depth: d, y: seat, rounding: 0.08)
        slab(trim, width: w * 0.94, height: h * 0.48, depth: d * 0.17, y: h * 0.76, z: -d * 0.40, rounding: 0.06)
        for side in [-1.0, 1.0] {
            let x = side * w * 0.43
            slab(wood, width: w * 0.085, height: h * 0.045, depth: d * 0.82, x: x, y: h * 0.69, rounding: 0.014)
        }
    }

    private func bench() {
        pairedLegs(height: h * 0.83, thickness: minSide * 0.19, span: 0.73, material: shadow)
        slab(main, width: w, height: h * 0.20, depth: d, y: h * 0.90, rounding: 0.05)
        slab(trim, width: w * 0.90, height: h * 0.06, depth: d * 0.91, y: h * 0.98, rounding: 0.016)
    }

    private func stool() {
        pairedLegs(height: h * 0.86, thickness: minSide * 0.10, span: 0.62, material: frame)
        post(main, radius: minSide * 0.50, height: h * 0.13, y: h * 0.93)
        slab(shadow, width: w * 0.63, height: h * 0.05, depth: d * 0.07, y: h * 0.33, z: d * 0.31)
    }

    private func table(apron: Bool) {
        pairedLegs(height: h * 0.95, thickness: minSide * (apron ? 0.077 : 0.11), material: shadow)
        slab(main, width: w, height: h * 0.11, depth: d, y: h * 0.945, rounding: 0.045)
        if apron {
            slab(shadow, width: w * 0.86, height: h * 0.12, depth: d * 0.85, y: h * 0.84, rounding: 0.015)
        } else {
            slab(trim, width: w * 0.90, height: h * 0.09, depth: d * 0.79, y: h * 0.35, rounding: 0.026)
            tabletopBook(x: -w * 0.23, y: h + 0.035, z: -d * 0.10, width: w * 0.25, depth: d * 0.31)
        }
    }

    private func pedestalTable() {
        post(shadow, radius: minSide * 0.29, height: h * 0.14, y: h * 0.075)
        post(trim, radius: minSide * 0.13, height: h * 0.84, y: h * 0.51)
        post(main, radius: minSide * 0.50, height: h * 0.12, y: h * 0.94)
    }

    private func desk() {
        pairedLegs(height: h * 0.95, thickness: minSide * 0.091, material: frame)
        slab(main, width: w, height: h * 0.075, depth: d, y: h * 0.9625, rounding: 0.028)
        slab(shadow, width: w * 0.29, height: h * 0.34, depth: d * 0.82, x: w * 0.28, y: h * 0.78, rounding: 0.028)
        slab(gold, width: w * 0.13, height: h * 0.026, depth: 0.035, x: w * 0.28, y: h * 0.82, z: d * 0.42, rounding: 0.008)
        tabletopBook(x: -w * 0.33, y: h + 0.04, z: -d * 0.19, width: w * 0.19, depth: d * 0.32)
    }

    private func tabletopBook(x: Double, y: Double, z: Double, width: Double, depth: Double) {
        slab(shadow, width: width, height: 0.06, depth: depth, x: x, y: y, z: z, rounding: 0.012)
        slab(cream, width: width * 0.94, height: 0.036, depth: depth * 0.91, x: x, y: y, z: z + depth * 0.05, rounding: 0.005)
        slab(trim, width: width, height: 0.012, depth: depth, x: x, y: y + 0.032, z: z, rounding: 0.007)
    }

    private func bed() {
        pairedLegs(height: h * 0.28, thickness: w * 0.06, material: wood)
        slab(shadow, width: w, height: h * 0.22, depth: d, y: h * 0.30, rounding: 0.055)
        slab(main, width: w, height: h * 0.79, depth: d * 0.079, y: h * 0.605, z: -d * 0.459, rounding: 0.065)
        slab(cream, width: w * 0.95, height: h * 0.16, depth: d * 0.91, y: h * 0.47, z: d * 0.015, rounding: 0.052)
        slab(trim, width: w * 0.97, height: h * 0.084, depth: d * 0.55, y: h * 0.56, z: d * 0.19, rounding: 0.036)
        for side in [-1.0, 1.0] {
            slab(cream, width: w * 0.40, height: h * 0.105, depth: d * 0.20, x: w * 0.23 * side, y: h * 0.61, z: -d * 0.26, rounding: 0.055)
        }
    }

    private func console() {
        pairedLegs(height: h * 0.65, thickness: minSide * 0.12, material: frame)
        slab(main, width: w, height: h * 0.37, depth: d, y: h * 0.815, rounding: 0.043)
        slab(shadow, width: w * 0.008, height: h * 0.30, depth: 0.02, y: h * 0.822, z: d * 0.497)
        for side in [-1.0, 1.0] {
            slab(gold, width: w * 0.11, height: 0.024, depth: 0.024, x: w * 0.25 * side, y: h * 0.84, z: d * 0.521, rounding: 0.009)
        }
    }

    private func shelf() {
        let count = max(3, min(5, Int(h * 2.4)))
        for side in [-1.0, 1.0] {
            slab(frame, width: w * 0.064, height: h, depth: d * 0.96, x: w * 0.468 * side, y: h * 0.50, rounding: 0.014)
        }
        for row in 0..<count {
            let y = h * (0.07 + 0.87 * Double(row) / Double(count - 1))
            slab(main, width: w, height: h * 0.032, depth: d, y: y, rounding: 0.013)
            if row < count - 1 {
                shelvedVolumes(row: row, y: y)
            }
        }
    }

    private func shelvedVolumes(row: Int, y: Double) {
        let colors: [FoundryMaterial] = [.ochre, .rust, .cream, .olive, .terracotta, .slate]
        for column in 0..<4 {
            let fill = FoundryWorldCraft.finish(colors[(row * 3 + column) % colors.count])
            let height = h * (0.082 + Double((column + row * 3) % 4) * 0.012)
            let x = Double(column) * w * 0.072 - w * 0.29 + Double(row % 3) * w * 0.09
            slab(fill, width: w * 0.061, height: height, depth: d * 0.60, x: x, y: y + height / 2 + h * 0.018, z: 0, rounding: 0.004)
        }
    }

    private func cabinet(tall: Bool) {
        let baseHeight = h * (tall ? 0.045 : 0.14)
        pairedLegs(height: baseHeight, thickness: minSide * 0.16, material: shadow)
        slab(shadow, width: w, height: h - baseHeight, depth: d * 0.95, y: (h + baseHeight) / 2, rounding: 0.035)
        for side in [-1.0, 1.0] {
            slab(main, width: w * 0.477, height: (h - baseHeight) * 0.94, depth: d * 0.09, x: w * 0.244 * side, y: (h + baseHeight) / 2, z: d * 0.454, rounding: 0.023)
            slab(gold, width: 0.026, height: h * (tall ? 0.13 : 0.08), depth: 0.028, x: w * 0.077 * side, y: h * 0.54, z: d * 0.516, rounding: 0.008)
        }
    }

    private func plinth() {
        slab(main, width: w, height: h, depth: d, y: h * 0.5, rounding: 0.018)
        slab(shadow, width: w * 0.94, height: h * 0.046, depth: d * 0.94, y: h * 0.025)
    }

    private func plant(tall: Bool) {
        let pot = h * (tall ? 0.24 : 0.37)
        taper(main, top: minSide * 0.36, bottom: minSide * 0.25, height: pot, y: pot * 0.5)
        post(FoundryWorldCraft.finish(.basalt), radius: minSide * 0.34, height: pot * 0.06, y: pot * 0.984)
        post(wood, radius: minSide * (tall ? 0.058 : 0.034), height: h * 0.58, y: h * 0.52)
        let leaves: [FoundryMaterial] = [.olive, .sage, .olive, .sage, .sage]
        for index in 0..<(tall ? 13 : 9) {
            let angle = Double(index) * 2.39996
            let stagger = 1 - Double(index % 5) * 0.09
            let radius = minSide * (tall ? 0.29 : 0.26) * stagger
            let spread = minSide * 0.26 * (1 - Double(index % 5) * 0.13)
            let height = pot + (h - pot) * (0.53 + Double(index % 5) * 0.069)
            bulge(FoundryWorldCraft.finish(leaves[index % leaves.count], tone: 0.77 + Double(index % 5) * 0.11), radius: radius, x: cos(angle) * spread, y: height, z: sin(angle) * spread, scale: (1, tall ? 1.2 : 0.60, 0.85))
        }
    }

    private func lamp(onTable: Bool) {
        let base = onTable ? h * 0.11 : h * 0.035
        post(shadow, radius: minSide * 0.32, height: base, y: base / 2)
        post(gold, radius: minSide * 0.036, height: h * 0.76, y: h * 0.385)
        taper(main, top: minSide * 0.24, bottom: minSide * 0.48, height: h * 0.23, y: h * 0.88)
        bulb(radius: minSide * 0.19, y: h * 0.765)
    }

    private func pendant() {
        let shadeDepth = min(h * 0.53, minSide * 0.51)
        post(frame, radius: minSide * 0.025, height: h - shadeDepth, y: (h + shadeDepth) / 2)
        taper(main, top: minSide * 0.19, bottom: minSide * 0.48, height: shadeDepth, y: shadeDepth / 2)
        bulb(radius: minSide * 0.22, y: minSide * 0.035)
    }

    private func bulb(radius: Double, y: Double) {
        let glow = FoundryWorldCraft.color(0xFFB36A)
        let glass = FoundryWorldCraft.surface(FoundryWorldCraft.color(0xFFE1AE), glow: glow)
        bulge(glass, radius: radius, y: y, scale: (1, 0.39, 1))
    }

    private func rug() {
        slab(shadow, width: w, height: h * 0.49, depth: d, y: h * 0.26, rounding: 0.013)
        slab(main, width: w * 0.95, height: h * 0.52, depth: d * 0.94, y: h * 0.68, rounding: 0.013)
        slab(trim, width: w * 0.83, height: h * 0.27, depth: d * 0.82, y: h * 0.98, rounding: 0.011)
        for stripe in -3...3 {
            slab(main, width: w * 0.64, height: h * 0.12, depth: d * 0.012, y: h * 1.16, z: Double(stripe) * d * 0.115)
        }
    }

    private func screen() {
        let panel = w / 3
        for index in -1...1 {
            let x = Double(index) * panel
            slab(shadow, width: panel * 0.95, height: h, depth: d * 0.74, x: x, y: h / 2, rounding: 0.021)
            slab(main, width: panel * 0.84, height: h * 0.85, depth: d * 0.78, x: x, y: h * 0.53, rounding: 0.014)
            for rail in -2...2 {
                slab(trim, width: panel * 0.035, height: h * 0.85, depth: d * 0.88, x: x + Double(rail) * panel * 0.14, y: h * 0.53)
            }
        }
    }

    private func sculpture() {
        slab(shadow, width: w, height: h * 0.14, depth: d, y: h * 0.07, rounding: 0.022)
        let hoop = SCNTorus(ringRadius: min(w * 0.28, h * 0.28), pipeRadius: minSide * 0.10)
        hoop.ringSegmentCount = 37
        hoop.pipeSegmentCount = 12
        let arc = FoundryWorldCraft.install(hoop, on: node, main, y: h * 0.62)
        arc.eulerAngles = SCNVector3(0.49, 0.36, 0.93)
        bulge(trim, radius: minSide * 0.20, x: -w * 0.14, y: h * 0.32, z: d * 0.08, scale: (1, 1.53, 1))
    }

    private func vase() {
        bulge(main, radius: minSide * 0.40, y: h * 0.38, scale: (1, h / (minSide * 1.17), 1))
        taper(trim, top: minSide * 0.23, bottom: minSide * 0.28, height: h * 0.31, y: h * 0.81)
        post(shadow, radius: minSide * 0.17, height: h * 0.023, y: h * 0.968)
    }

    private func bowl() {
        taper(main, top: minSide * 0.49, bottom: minSide * 0.28, height: h * 0.85, y: h * 0.435)
        post(shadow, radius: minSide * 0.43, height: h * 0.07, y: h * 0.846)
        post(trim, radius: minSide * 0.32, height: h * 0.14, y: h * 0.083)
    }

    private func ottoman() {
        pairedLegs(height: h * 0.17, thickness: minSide * 0.073, material: wood)
        slab(shadow, width: w, height: h * 0.54, depth: d, y: h * 0.44, rounding: 0.12)
        slab(main, width: w, height: h * 0.32, depth: d, y: h * 0.82, rounding: 0.09)
    }

    private func mirror() {
        let reflection = FoundryWorldCraft.surface(FoundryWorldCraft.color(0x9E9B97), roughness: 0.19, metalness: 0.64, glow: FoundryWorldCraft.color(0x363945))
        slab(main, width: w, height: h, depth: d, y: h / 2, rounding: 0.055)
        slab(reflection, width: w * 0.92, height: h * 0.94, depth: d * 0.23, y: h * 0.5, z: d * 0.51, rounding: 0.008)
        slab(frame, width: w * 0.82, height: h * 0.024, depth: d * 1.42, y: h * 0.031, z: d * 0.20)
    }

    private func picture() {
        slab(frame, width: w, height: h, depth: d, y: h * 0.5, rounding: 0.021)
        slab(cream, width: w * 0.93, height: h * 0.89, depth: d * 0.42, y: h * 0.50, z: d * 0.37, rounding: 0.011)
        slab(main, width: w * 0.72, height: h * 0.71, depth: d * 0.31, y: h * 0.50, z: d * 0.44)
        slab(gold, width: w * 0.28, height: h * 0.49, depth: d * 0.26, x: w * 0.132, y: h * 0.52, z: d * 0.48)
        bulge(trim, radius: min(w, h) * 0.18, x: -w * 0.119, y: h * 0.53, z: d * 0.58, scale: (1, 1, 0.08))
    }

    private func books() {
        let count = max(3, min(6, Int(h / 0.042)))
        for index in 0..<count {
            let offset = Double(index % 3 - 1) * w * 0.045
            tabletopBook(x: offset, y: Double(index) * h / Double(count) + 0.037, z: -offset, width: w * (0.91 - Double(index) * 0.028), depth: d * 0.87)
        }
    }

    private func coatStand() {
        post(shadow, radius: minSide * 0.49, height: h * 0.016, y: h * 0.013)
        post(main, radius: minSide * 0.086, height: h * 0.97, y: h * 0.50)
        for index in 0..<4 {
            let angle = Double(index) * .pi / 2
            let peg = SCNNode()
            peg.position.y = Float(h * (0.73 + Double(index) * 0.042))
            peg.eulerAngles.y = Float(angle)
            node.addChildNode(peg)
            FoundryWorldCraft.box(peg, trim, width: minSide * 0.48, height: minSide * 0.11, depth: minSide * 0.096, x: minSide * 0.21, radius: 0.012)
        }
    }

    private func fireplace() {
        let inset = FoundryWorldCraft.surface(FoundryWorldCraft.color(0x181416))
        slab(main, width: w, height: h, depth: d, y: h / 2, rounding: 0.032)
        slab(inset, width: w * 0.76, height: h * 0.58, depth: d * 0.14, y: h * 0.47, z: d * 0.476, rounding: 0.018)
        let flame = FoundryWorldCraft.surface(FoundryWorldCraft.color(0xFF792E), glow: FoundryWorldCraft.color(0xFF6224))
        for index in 0..<6 {
            let height = h * (0.10 + Double((index * 7) % 4) * 0.045)
            slab(flame, width: w * 0.057, height: height, depth: d * 0.06, x: w * (-0.25 + Double(index) * 0.10), y: h * 0.235 + height * 0.5, z: d * 0.561, rounding: 0.015)
        }
    }
}
