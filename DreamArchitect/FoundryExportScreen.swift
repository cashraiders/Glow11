import SwiftUI
import UIKit

private enum FoundryExportFormat: String, CaseIterable, Identifiable {
    case json, pdf, png
    var id: String { rawValue }

    var title: String {
        switch self {
        case .json: "Editable Project"
        case .pdf: "Floor Plan"
        case .png: "3D Render"
        }
    }

    var subtitle: String {
        switch self {
        case .json: "JSON · reopens in Dream Architect"
        case .pdf: "PDF · overview and room sheets"
        case .png: "PNG · architectural image"
        }
    }

    var symbol: String {
        switch self {
        case .json: "doc.badge.gearshape"
        case .pdf: "map"
        case .png: "photo"
        }
    }

    @MainActor
    func strategy(useFeet: Bool) -> any FoundryProjectExportStrategy {
        switch self {
        case .json: FoundryJSONExportStrategy()
        case .pdf: FoundryPDFExportStrategy(useFeet: useFeet)
        case .png: FoundryPNGExportStrategy()
        }
    }
}

struct FoundryExportScreen: View {
    let project: FoundryProject
    let useFeet: Bool
    @State private var output: FoundryExportResult?
    @State private var selection: FoundryExportFormat?
    @State private var failure: String?

    var body: some View {
        VStack(spacing: 0) {
            FoundrySheetTop(title: "Export Project", caption: project.name)
            ScrollView {
                VStack(spacing: 9) {
                    ForEach(FoundryExportFormat.allCases) { format in
                        Button {
                            selection = format
                            Task { @MainActor in
                                try? await Task.sleep(for: .milliseconds(90))
                                create(format)
                            }
                        } label: {
                            row(format)
                        }
                        .buttonStyle(FoundryPressBehavior())
                        .disabled(selection != nil)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
            }
        }
        .presentationDetents([.medium, .large])
        .presentationBackground(FoundryInk.background)
        .sheet(item: $output) { result in
            FoundryActivitySheet(file: result.url)
        }
        .alert("Export unavailable", isPresented: Binding(get: { failure != nil }, set: { if !$0 { failure = nil } })) {
            Button("OK", role: .cancel) { failure = nil }
        } message: {
            Text(failure ?? "")
        }
    }

    private func row(_ format: FoundryExportFormat) -> some View {
        HStack(spacing: 12) {
            Image(systemName: format.symbol).foregroundStyle(FoundryInk.gold).frame(width: 24)
            VStack(alignment: .leading, spacing: 3) {
                Text(format.title).font(FoundryType.body(15, weight: .bold)).foregroundStyle(FoundryInk.paper)
                Text(format.subtitle).font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
            }
            Spacer()
            if selection == format {
                ProgressView().tint(FoundryInk.gold)
            } else {
                Image(systemName: "square.and.arrow.up").foregroundStyle(FoundryInk.orange)
            }
        }
        .padding(13)
        .frame(minHeight: 58)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 13))
        .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(FoundryInk.stroke, lineWidth: 1))
    }

    @MainActor
    private func create(_ format: FoundryExportFormat) {
        defer { selection = nil }
        do {
            let strategy = format.strategy(useFeet: useFeet)
            output = FoundryExportResult(url: try FoundryProjectTransfer.file(for: project, using: strategy))
        } catch {
            failure = error.localizedDescription
        }
    }
}

private struct FoundryExportResult: Identifiable {
    let url: URL
    var id: URL { url }
}

private struct FoundryActivitySheet: UIViewControllerRepresentable {
    let file: URL

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [file], applicationActivities: nil)
    }

    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}

@MainActor
private protocol FoundryProjectExportStrategy {
    var fileExtension: String { get }
    func encode(_ project: FoundryProject) throws -> Data
}

private struct FoundryJSONExportStrategy: FoundryProjectExportStrategy {
    let fileExtension = FoundryExportFormat.json.rawValue

    func encode(_ project: FoundryProject) throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return try encoder.encode(project)
    }
}

private struct FoundryPDFExportStrategy: FoundryProjectExportStrategy {
    let fileExtension = FoundryExportFormat.pdf.rawValue
    let useFeet: Bool

    func encode(_ project: FoundryProject) -> Data {
        FoundryPrintPlan.document(project: project, useFeet: useFeet)
    }
}

private struct FoundryPNGExportStrategy: FoundryProjectExportStrategy {
    let fileExtension = FoundryExportFormat.png.rawValue

    func encode(_ project: FoundryProject) throws -> Data {
        guard let image = FoundryWorldSnapshot.render(project: project, size: CGSize(width: 1440, height: 1080)),
              let encoded = image.pngData() else { throw FoundryTransferFailure.unavailableImage }
        return encoded
    }
}

@MainActor
private enum FoundryProjectTransfer {
    static func file(for project: FoundryProject, using strategy: any FoundryProjectExportStrategy) throws -> URL {
        let data = try strategy.encode(project)
        let directory = FileManager.default.temporaryDirectory.appending(path: "DreamArchitect", directoryHint: .isDirectory)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let allowed = CharacterSet.alphanumerics.union(.init(charactersIn: "-_"))
        let stem = project.name.components(separatedBy: allowed.inverted).filter { !$0.isEmpty }.joined(separator: "-")
        let name = String(stem.prefix(50))
        let file = directory.appending(path: "\(name.isEmpty ? "Dream-Architect" : name).\(strategy.fileExtension)")
        try data.write(to: file, options: .atomic)
        return file
    }
}

@MainActor
private enum FoundryPrintPlan {
    static let page = CGRect(x: 0, y: 0, width: 792, height: 612)
    static let accent = UIColor(red: 0.64, green: 0.30, blue: 0.13, alpha: 1)
    static let line = UIColor(white: 0.21, alpha: 1)

    static func document(project: FoundryProject, useFeet: Bool) -> Data {
        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = [kCGPDFContextTitle as String: project.name, kCGPDFContextCreator as String: "Dream Architect"]
        let renderer = UIGraphicsPDFRenderer(bounds: page, format: format)
        return renderer.pdfData { context in
            context.beginPage()
            let area = FoundryStudioSettings.area(project.area, useFeet: useFeet)
            header(title: project.name, detail: "Project overview • \(project.rooms.count) rooms • \(area)", pageNumber: 1)
            plot(rooms: project.rooms, connections: project.connections, bounds: project.bounds, context: context.cgContext)
            for (index, room) in project.rooms.enumerated() {
                context.beginPage()
                let area = FoundryStudioSettings.area(room.area, useFeet: useFeet)
                header(title: room.name, detail: "\(room.shape.title) • \(room.style.title) • \(area) • \(room.objects.count) objects", pageNumber: index + 2)
                plot(rooms: [room], connections: [], bounds: room.worldBounds, context: context.cgContext)
                let dimensions = [room.width, room.depth, room.height].map { FoundryStudioSettings.length($0, useFeet: useFeet) }.joined(separator: " × ")
                text("\(dimensions)    /    \(room.floor.title) floor    /    \(room.wall.title) walls", at: CGPoint(x: 44, y: 545), size: 12, weight: .medium)
            }
        }
    }

    private static func header(title: String, detail: String, pageNumber: Int) {
        text("DREAM ARCHITECT", at: CGPoint(x: 44, y: 34), size: 10, weight: .bold, color: accent)
        let attributes: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 28, weight: .semibold), .foregroundColor: line]
        (title as NSString).draw(with: CGRect(x: 44, y: 52, width: 704, height: 40), options: [.truncatesLastVisibleLine], attributes: attributes, context: nil)
        text(detail, at: CGPoint(x: 44, y: 97), size: 12, weight: .regular)
        text("SHEET \(pageNumber)", at: CGPoint(x: 681, y: 567), size: 9, weight: .semibold, color: accent)
    }

    private static func plot(rooms: [FoundryRoom], connections: [FoundryConnection], bounds: FoundryBounds, context: CGContext) {
        let box = CGRect(x: 44, y: 132, width: 704, height: 395)
        context.saveGState()
        context.setFillColor(UIColor(white: 0.975, alpha: 1).cgColor)
        context.fill(box)
        context.clip(to: box)
        context.translateBy(x: box.minX, y: box.minY)
        let projection = FoundryPlanProjection(bounds: bounds, size: box.size, padding: 47)
        for connection in connections {
            context.setLineWidth(max(1, connection.width * projection.scale))
            context.setStrokeColor(UIColor(white: 0.83, alpha: 1).cgColor)
            context.move(to: projection.position(connection.from))
            context.addLine(to: projection.position(connection.to))
            context.strokePath()
        }
        for room in rooms { draw(room, transformation: projection, context: context) }
        context.restoreGState()
    }

    private static func draw(_ room: FoundryRoom, transformation: FoundryPlanProjection, context: CGContext) {
        context.addPath(transformation.polygon(room.worldOutline).cgPath)
        context.setFillColor(UIColor(FoundryInk.hex(room.floor.hex)).withAlphaComponent(0.17).cgColor)
        context.setStrokeColor(line.cgColor)
        context.setLineWidth(1.3)
        context.drawPath(using: .fillStroke)
        let objects = room.objects.sorted { a, b in a.item.form.occupancy == .textile && b.item.form.occupancy != .textile }
        for object in objects {
            context.addPath(transformation.polygon(object.corners().map(room.toWorld)).cgPath)
            context.setFillColor(UIColor(FoundryInk.hex(object.item.finish.hex)).withAlphaComponent(0.50).cgColor)
            context.setStrokeColor(line.withAlphaComponent(0.56).cgColor)
            context.setLineWidth(0.6)
            context.drawPath(using: .fillStroke)
        }
        let anchor = transformation.position(FoundryPoint(x: room.worldBounds.minX, z: room.worldBounds.maxZ))
        let labelWidth = max(30, room.width * transformation.scale)
        let attributes: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 9, weight: .semibold), .foregroundColor: line]
        (room.name as NSString).draw(with: CGRect(x: anchor.x, y: anchor.y + 4, width: labelWidth, height: 14), options: [.truncatesLastVisibleLine], attributes: attributes, context: nil)
    }

    private static func text(_ value: String, at point: CGPoint, size: CGFloat, weight: UIFont.Weight, color: UIColor? = nil) {
        (value as NSString).draw(at: point, withAttributes: [.font: UIFont.systemFont(ofSize: size, weight: weight), .foregroundColor: color ?? line])
    }
}
