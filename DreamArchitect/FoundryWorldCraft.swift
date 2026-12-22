import SceneKit
import UIKit

@MainActor
enum FoundryWorldCraft {
    private struct FinishKey: Hashable {
        let material: FoundryMaterial
        let tone: Double
    }

    private static var finishes: [FinishKey: SCNMaterial] = [:]
    private static var floors: [FoundryMaterial: UIImage] = [:]

    static func color(_ hex: UInt32, alpha: CGFloat = 1) -> UIColor {
        UIColor(
            red: CGFloat((hex >> 16) & 255) / 255,
            green: CGFloat((hex >> 8) & 255) / 255,
            blue: CGFloat(hex & 255) / 255,
            alpha: alpha
        )
    }

    static func surface(
        _ color: UIColor,
        roughness: Double = 0.72,
        metalness: Double = 0,
        glow: UIColor? = nil
    ) -> SCNMaterial {
        let material = SCNMaterial()
        material.lightingModel = .physicallyBased
        material.diffuse.contents = color
        material.roughness.contents = roughness
        material.metalness.contents = metalness
        material.emission.contents = glow
        return material
    }

    static func finish(_ finish: FoundryMaterial, tone: Double = 1) -> SCNMaterial {
        let key = FinishKey(material: finish, tone: tone)
        if let result = finishes[key] { return result }
        let result = surface(
            shaded(color(finish.hex), by: tone),
            roughness: finish.roughness,
            metalness: finish.metalness
        )
        finishes[key] = result
        return result
    }

    static func shaded(_ color: UIColor, by amount: Double) -> UIColor {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 1
        color.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        return UIColor(
            red: min(1, red * amount),
            green: min(1, green * amount),
            blue: min(1, blue * amount),
            alpha: alpha
        )
    }

    static func box(
        _ parent: SCNNode,
        _ material: SCNMaterial,
        width: Double,
        height: Double,
        depth: Double,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0,
        radius: Double = 0
    ) {
        let shape = SCNBox(width: width, height: height, length: depth, chamferRadius: radius)
        if radius > 0 { shape.chamferSegmentCount = 2 }
        install(shape, on: parent, material, x: x, y: y, z: z)
    }

    static func cylinder(
        _ parent: SCNNode,
        _ material: SCNMaterial,
        radius: Double,
        height: Double,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0
    ) {
        let shape = SCNCylinder(radius: radius, height: height)
        shape.radialSegmentCount = 20
        install(shape, on: parent, material, x: x, y: y, z: z)
    }

    static func sphere(
        _ parent: SCNNode,
        _ material: SCNMaterial,
        radius: Double,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0,
        scale: (Double, Double, Double) = (1, 1, 1)
    ) {
        let shape = SCNSphere(radius: radius)
        shape.segmentCount = 16
        let node = install(shape, on: parent, material, x: x, y: y, z: z)
        node.scale = SCNVector3(scale.0, scale.1, scale.2)
    }

    static func cone(
        _ parent: SCNNode,
        _ material: SCNMaterial,
        top: Double,
        bottom: Double,
        height: Double,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0
    ) {
        let shape = SCNCone(topRadius: top, bottomRadius: bottom, height: height)
        shape.radialSegmentCount = 22
        install(shape, on: parent, material, x: x, y: y, z: z)
    }

    @discardableResult
    static func install(
        _ geometry: SCNGeometry,
        on parent: SCNNode,
        _ material: SCNMaterial,
        x: Double = 0,
        y: Double = 0,
        z: Double = 0
    ) -> SCNNode {
        geometry.firstMaterial = material
        let node = SCNNode(geometry: geometry)
        node.position = SCNVector3(x, y, z)
        parent.addChildNode(node)
        return node
    }

    static func polygon(
        _ outline: [FoundryPoint],
        depth: Double,
        at y: Double,
        material: SCNMaterial,
        parent: SCNNode
    ) {
        guard let start = outline.first else { return }
        let path = UIBezierPath()
        path.move(to: CGPoint(x: start.x, y: -start.z))
        for point in outline.dropFirst() {
            path.addLine(to: CGPoint(x: point.x, y: -point.z))
        }
        path.close()
        let shape = SCNShape(path: path, extrusionDepth: depth)
        shape.chamferRadius = 0
        let mesh = install(shape, on: parent, material, y: y)
        mesh.eulerAngles.x = -.pi / 2
    }

    static func light(
        _ parent: SCNNode,
        type: SCNLight.LightType,
        color: UIColor,
        intensity: CGFloat,
        position: SCNVector3 = SCNVector3Zero,
        angles: SCNVector3 = SCNVector3Zero
    ) -> SCNLight {
        let light = SCNLight()
        light.type = type
        light.color = color
        light.intensity = intensity
        let emitter = SCNNode()
        emitter.light = light
        emitter.position = position
        emitter.eulerAngles = angles
        parent.addChildNode(emitter)
        return light
    }

    static func specialFloor(_ finish: FoundryMaterial, width: Double, depth: Double) -> SCNMaterial {
        let material = surface(color(finish.hex), roughness: finish.roughness, metalness: finish.metalness)
        let isWood = [FoundryMaterial.oak, .walnut, .ash, .teak].contains(finish)
        let image = floors[finish] ?? floorTexture(finish, planks: isWood)
        floors[finish] = image
        material.diffuse.contents = image
        material.diffuse.wrapS = .repeat
        material.diffuse.wrapT = .repeat
        material.diffuse.contentsTransform = SCNMatrix4MakeScale(
            Float(max(1, width / 4)),
            Float(max(1, depth / 4)),
            1
        )
        return material
    }

    static func floorTexture(_ finish: FoundryMaterial, planks: Bool) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let side: CGFloat = 256
        let drawing = UIGraphicsImageRenderer(size: CGSize(width: side, height: side), format: format)
        let base = color(finish.hex)
        return drawing.image { context in
            let cg = context.cgContext
            base.setFill()
            cg.fill(CGRect(x: 0, y: 0, width: side, height: side))
            let rows = planks ? 16 : 4
            let height = side / CGFloat(rows)
            for row in 0..<rows {
                let top = CGFloat(row) * height
                let offset = CGFloat((row * 73) % 128)
                for col in -1..<2 {
                    let x = CGFloat(col) * 128 + offset
                    let variation = Double(abs((row * 101 + col * 53) % 21) - 10) / 65
                    shaded(base, by: 1 + variation).setFill()
                    cg.fill(CGRect(x: x, y: top, width: 128, height: height))
                    shaded(base, by: 0.67).setStroke()
                    cg.setLineWidth(planks ? 0.55 : 1)
                    cg.stroke(CGRect(x: x, y: top, width: 128, height: height))
                }
            }
            textureGrain(cg, color: base, planks: planks)
        }
    }

    static func textureGrain(_ cg: CGContext, color: UIColor, planks: Bool) {
        for grain in 0..<900 {
            let x = CGFloat((grain * 197 + grain / 31 * 43) % 256)
            let y = CGFloat((grain * 153 + grain / 13 * 71) % 256)
            let shade = grain.isMultiple(of: 3) ? 0.70 : 1.18
            let span = planks ? CGFloat(2 + grain % 17) : CGFloat(1 + grain % 3)
            shaded(color, by: shade).withAlphaComponent(0.31).setFill()
            cg.fill(CGRect(x: x, y: y, width: span, height: planks ? 0.55 : span))
        }
    }

    static func environment(_ mood: FoundryWorldMood) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let size = CGSize(width: 256, height: 128)
        return UIGraphicsImageRenderer(size: size, format: format).image { context in
            let cg = context.cgContext
            let colors = [mood.sky.cgColor, mood.horizon.cgColor, color(0x232022).cgColor]
            if let gradient = CGGradient(
                colorsSpace: CGColorSpaceCreateDeviceRGB(),
                colors: colors as CFArray,
                locations: [0, 0.53, 1]
            ) {
                cg.drawLinearGradient(gradient, start: .zero, end: CGPoint(x: 0, y: size.height), options: [])
            }
            mood.sun.withAlphaComponent(0.61).setFill()
            cg.fillEllipse(in: CGRect(x: 63, y: 38, width: 42, height: 19))
        }
    }

    static func weatherImage(_ mood: FoundryWorldMood, weather: FoundryWeather) -> UIImage {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        return UIGraphicsImageRenderer(size: CGSize(width: 384, height: 384), format: format).image { context in
            let cg = context.cgContext
            if let gradient = CGGradient(
                colorsSpace: CGColorSpaceCreateDeviceRGB(),
                colors: [mood.sky.cgColor, mood.horizon.cgColor, mood.sky.cgColor] as CFArray,
                locations: [0, 0.60, 1]
            ) {
                cg.drawLinearGradient(gradient, start: .zero, end: CGPoint(x: 0, y: 384), options: [])
            }
            let tone = mood.horizon.withAlphaComponent(0.28)
            tone.setFill()
            for band in 0..<3 {
                let ridge = CGMutablePath()
                ridge.move(to: CGPoint(x: 0, y: 384))
                for column in 0..<22 {
                    let wave = CGFloat((column * 137 + band * 89 + column * column * 7) % 103) * 0.48
                    ridge.addLine(to: CGPoint(x: CGFloat(column) * 19, y: CGFloat(240 + band * 28) - wave))
                }
                ridge.addLine(to: CGPoint(x: 399, y: 384))
                ridge.closeSubpath()
                cg.addPath(ridge)
                cg.fillPath()
            }
            if weather == .clear {
                mood.sun.withAlphaComponent(0.91).setFill()
                cg.fillEllipse(in: CGRect(x: 263, y: 106, width: 31, height: 31))
            }
        }
    }
}

struct FoundryWorldMood {
    var sky: UIColor
    var horizon: UIColor
    var sun: UIColor
    var ambient: CGFloat
    var directional: CGFloat
    var fill: CGFloat

    @MainActor
    static func make(_ lighting: FoundryLighting, weather: FoundryWeather) -> Self {
        let hex = FoundryWorldCraft.color
        var mood: Self
        switch lighting {
        case .daylight:
            mood = .init(sky: hex(0x687D9C, 1), horizon: hex(0xE5C8A8, 1), sun: hex(0xFFF0D7, 1), ambient: 330, directional: 1050, fill: 410)
        case .goldenHour:
            mood = .init(sky: hex(0x6C4450, 1), horizon: hex(0xE3A163, 1), sun: hex(0xFFD19D, 1), ambient: 320, directional: 1150, fill: 350)
        case .moonlight:
            mood = .init(sky: hex(0x132344, 1), horizon: hex(0x67769E, 1), sun: hex(0xB9CCFC, 1), ambient: 280, directional: 650, fill: 320)
        case .studio:
            mood = .init(sky: hex(0x383745, 1), horizon: hex(0x858796, 1), sun: hex(0xFFF4DC, 1), ambient: 465, directional: 850, fill: 510)
        }
        switch weather {
        case .clear:
            break
        case .overcast:
            mood.horizon = hex(0xA6AAB0, 1)
            mood.directional *= 0.57
            mood.ambient *= 1.17
        case .rain:
            mood.sky = hex(0x313D52, 1)
            mood.horizon = hex(0x677484, 1)
            mood.directional *= 0.49
        case .snow:
            mood.sky = hex(0x74858D, 1)
            mood.horizon = hex(0xBAC8CB, 1)
            mood.directional *= 0.77
        case .fog:
            mood.sky = hex(0x667074, 1)
            mood.horizon = hex(0xA8A7A2, 1)
            mood.directional *= 0.55
            mood.ambient *= 1.18
        }
        return mood
    }
}
