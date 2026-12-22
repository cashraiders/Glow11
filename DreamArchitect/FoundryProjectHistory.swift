import Foundation

struct FoundryProjectHistory {
    private(set) var project: FoundryProject
    private var undoHistory: [FoundryProject.Snapshot] = []
    private var redoHistory: [FoundryProject.Snapshot] = []

    init(project: FoundryProject) {
        self.project = project
    }

    var canUndo: Bool { !undoHistory.isEmpty }
    var canRedo: Bool { !redoHistory.isEmpty }

    mutating func commit(_ candidate: FoundryProject) -> Bool {
        guard candidate != project else { return false }
        undoHistory.append(project.capture())
        if undoHistory.count > 40 { undoHistory.removeFirst() }
        redoHistory.removeAll()
        project = candidate
        project.updatedAt = .now
        return true
    }

    mutating func undo() -> Bool {
        guard let snapshot = undoHistory.popLast() else { return false }
        redoHistory.append(project.capture())
        project.restore(snapshot)
        return true
    }

    mutating func redo() -> Bool {
        guard let snapshot = redoHistory.popLast() else { return false }
        undoHistory.append(project.capture())
        project.restore(snapshot)
        return true
    }
}

extension FoundryProject {
    fileprivate struct Snapshot {
        fileprivate let project: FoundryProject
    }

    fileprivate func capture() -> Snapshot {
        Snapshot(project: self)
    }

    fileprivate mutating func restore(_ snapshot: Snapshot) {
        self = snapshot.project
        updatedAt = .now
    }
}
