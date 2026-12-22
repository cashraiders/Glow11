import Foundation
import Observation
import UIKit

@MainActor
@Observable
final class FoundryStudioStore {
    private(set) var projects: [FoundryProject] = []
    private(set) var favorites: Set<String> = []
    var problem: String?
    private let file: URL

    init(file: URL? = nil) {
        let directory = URL.applicationSupportDirectory.appending(path: "DreamArchitect", directoryHint: .isDirectory)
        self.file = file ?? directory.appending(path: "Studio.json")
        restore()
    }

    var sortedProjects: [FoundryProject] {
        projects.sorted { $0.updatedAt > $1.updatedAt }
    }

    func project(_ id: UUID) -> FoundryProject? {
        projects.first { $0.id == id }
    }

    @discardableResult
    func save(_ value: FoundryProject, refreshDate: Bool = true) -> UUID {
        var project = value
        if refreshDate { project.updatedAt = .now }
        if let position = projects.firstIndex(where: { $0.id == project.id }) {
            projects[position] = project
        } else {
            projects.append(project)
        }
        persist()
        return project.id
    }

    func remove(_ id: UUID) {
        projects.removeAll { $0.id == id }
        persist()
    }

    func duplicate(_ project: FoundryProject, title: String? = nil) -> UUID {
        save(FoundryProject(name: title ?? project.name + " Copy", rooms: project.rooms))
    }

    func openExample(_ project: FoundryProject) -> UUID {
        if let existing = self.project(project.id) { return existing.id }
        return save(project)
    }

    func toggleFavorite(_ id: String) {
        if favorites.contains(id) { favorites.remove(id) } else { favorites.insert(id) }
        persist()
    }

    func importProject(from url: URL) throws -> UUID {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }
        let limit = 2_500_000
        let contents = try FileHandle(forReadingFrom: url)
        defer { try? contents.close() }
        guard let data = try contents.read(upToCount: limit + 1), data.count <= limit else {
            throw FoundryTransferFailure.oversized
        }
        var imported = try JSONDecoder().decode(FoundryProject.self, from: data)
        guard !imported.rooms.isEmpty, imported.rooms.count <= FoundryProject.maxRooms,
              imported.rooms.allSatisfy({ $0.objects.count <= FoundryRoom.maxObjects }) else { throw FoundryTransferFailure.invalidPlan }
        imported.normalize()
        let title = imported.name.trimmingCharacters(in: .whitespacesAndNewlines)
        return duplicate(imported, title: title.isEmpty ? "Imported Space" : String(title.prefix(70)))
    }

    private func restore() {
        guard FileManager.default.fileExists(atPath: file.path) else { return }
        do {
            let library = try JSONDecoder().decode(FoundrySavedStudio.self, from: Data(contentsOf: file))
            projects = library.projects
            favorites = library.favorites
        } catch {
            problem = "Your studio library could not be opened."
        }
    }

    private func persist() {
        do {
            try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
            let data = try JSONEncoder().encode(FoundrySavedStudio(projects: projects, favorites: favorites))
            try data.write(to: file, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
        } catch {
            problem = "Your latest changes are still open, but they could not be written to this iPhone."
        }
    }
}

private struct FoundrySavedStudio: Codable {
    let projects: [FoundryProject]
    let favorites: Set<String>
}

enum FoundryTransferFailure: LocalizedError {
    case oversized
    case invalidPlan
    case unavailableImage

    var errorDescription: String? {
        switch self {
        case .oversized: "The project file is larger than 2.5 MB."
        case .invalidPlan: "The file must contain a project with 1–\(FoundryProject.maxRooms) rooms and up to \(FoundryRoom.maxObjects) objects per room."
        case .unavailableImage: "The 3D image could not be rendered."
        }
    }
}

enum FoundryStudioSettings {
    static let privacyURL = URL(string: "https://www.privacypolicies.com/live/59ae32b7-63b8-4cef-b8c3-1127a48876f1")!
    static let onboardingKey = "studio.intro.completed"
    static let hapticsKey = "studio.haptics"
    static let gridKey = "studio.plan.grid"
    static let feetKey = "studio.plan.feet"

    @MainActor
    static func tap() {
        let defaults = UserDefaults.standard
        if defaults.object(forKey: hapticsKey) == nil || defaults.bool(forKey: hapticsKey) {
            UISelectionFeedbackGenerator().selectionChanged()
        }
    }

    static func area(_ squareMeters: Double, useFeet: Bool) -> String {
        let suffix = useFeet ? "ft²" : "m²"
        let value = squareMeters * (useFeet ? 10.7639104 : 1)
        return value.formatted(.number.precision(.fractionLength(0))) + " " + suffix
    }

    static func length(_ meters: Double, useFeet: Bool) -> String {
        let suffix = useFeet ? "ft" : "m"
        let value = meters * (useFeet ? 3.28084 : 1)
        return value.formatted(.number.precision(.fractionLength(0...1))) + " " + suffix
    }
}
