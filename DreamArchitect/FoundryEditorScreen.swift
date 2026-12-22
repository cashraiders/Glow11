import SwiftUI
import UIKit

enum FoundryEditorSheet: String, Identifiable {
    case rooms, design, library, export
    var id: String { rawValue }
}

private enum FoundryViewportMode: String, CaseIterable {
    case plan = "Floor Plan"
    case model = "3D View"
}

struct FoundryEditorScreen: View {
    let studio: FoundryStudioStore
    @Environment(\.dismiss) private var dismiss
    @AppStorage(FoundryStudioSettings.feetKey) private var useFeet = false
    @State private var history: FoundryProjectHistory
    @State private var selectedRoom: UUID?
    @State private var objectID: UUID?
    @State private var mode: FoundryViewportMode = .plan
    @State private var sheet: FoundryEditorSheet?
    @State private var resetCount = 0
    @State private var walking = false
    @State private var renaming = false
    @State private var titleDraft = ""
    @State private var warning: String?

    init(initialProject: FoundryProject, studio: FoundryStudioStore) {
        self.studio = studio
        _history = State(initialValue: FoundryProjectHistory(project: initialProject))
        _selectedRoom = State(initialValue: initialProject.rooms.first?.id)
    }

    var body: some View {
        GeometryReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 11) {
                    toolbar
                    projectHeading
                    FoundryViewportSelector(selection: $mode)
                    viewport
                        .frame(height: max(215, proxy.size.height * 0.41))
                        .clipShape(RoundedRectangle(cornerRadius: 19))
                        .overlay(RoundedRectangle(cornerRadius: 19).strokeBorder(FoundryInk.stroke, lineWidth: 1).allowsHitTesting(false))
                    roomTabs
                    if let objectID, let object = room?.object(id: objectID) { objectTools(object) }
                    actions
                    Text(mode == .plan ? "Drag an object to move it. Drag the grid to pan." : "Drag to orbit. Pinch to zoom.")
                        .font(FoundryType.body(12))
                        .foregroundStyle(FoundryInk.muted)
                        .padding(.top, 1)
                }
                .padding(.horizontal, 17)
                .padding(.top, 8)
                .padding(.bottom, 12)
            }
            .scrollIndicators(.hidden)
        }
        .background(FoundryAtmosphere())
        .toolbar(.hidden, for: .navigationBar)
        .sheet(item: $sheet, content: sheetContent)
        .fullScreenCover(isPresented: $walking) { FoundryWalkthroughScreen(project: project) }
        .alert("Rename Project", isPresented: $renaming) {
            TextField("Project title", text: $titleDraft)
            Button("Save") { rename() }.disabled(titleDraft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            Button("Cancel", role: .cancel) {}
        }
        .alert("Studio Editor", isPresented: Binding(get: { warning != nil }, set: { if !$0 { warning = nil } })) {
            Button("OK", role: .cancel) { warning = nil }
        } message: { Text(warning ?? "") }
    }

    private var project: FoundryProject { history.project }

    private var room: FoundryRoom? {
        selectedRoom.flatMap(project.room(id:))
    }

    private var orderedRooms: [FoundryRoom] {
        project.rooms.sorted { $0.x < $1.x }
    }

    private var toolbar: some View {
        HStack(spacing: 7) {
            FoundryRoundButton(symbol: "chevron.left", label: "Back to studio") { dismiss() }
            Spacer()
            FoundryRoundButton(symbol: "arrow.uturn.backward", label: "Undo") { undo() }
                .disabled(!history.canUndo).opacity(history.canUndo ? 1 : 0.37)
            FoundryRoundButton(symbol: "arrow.uturn.forward", label: "Redo") { redo() }
                .disabled(!history.canRedo).opacity(history.canRedo ? 1 : 0.37)
            FoundryRoundButton(symbol: "square.and.arrow.up", label: "Export project") { sheet = .export }
        }
    }

    private var projectHeading: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 3) {
                FoundryEyebrow(title: "Project editor")
                Button {
                    titleDraft = project.name
                    renaming = true
                } label: {
                    HStack(alignment: .firstTextBaseline, spacing: 7) {
                        Text(project.name).font(FoundryType.display(44)).lineLimit(1).minimumScaleFactor(0.65)
                        Image(systemName: "pencil").font(.system(size: 12, weight: .semibold)).foregroundStyle(FoundryInk.orange)
                    }
                    .foregroundStyle(FoundryInk.paper)
                    .accessibilityLabel("Rename \(project.name)")
                }
                .buttonStyle(.plain)
                let count = project.rooms.count
                Text("\(count) \(count == 1 ? "room" : "rooms") · \(FoundryStudioSettings.area(project.area, useFeet: useFeet))")
                    .font(FoundryType.body(13))
                    .foregroundStyle(FoundryInk.muted)
            }
            Spacer(minLength: 3)
            FoundryRoundButton(symbol: "figure.walk", label: "Walk through project", emphasized: true) { walking = true }
        }
    }

    @ViewBuilder
    private var viewport: some View {
        switch mode {
        case .plan:
            FoundryPlanEditorCanvas(project: project, selectedRoom: selectedRoom, selectedObject: objectID, reset: resetCount, select: chooseRoom, move: moveObject)
        case .model:
            FoundryWorldView(project: project, mode: .orbit, reset: resetCount)
                .overlay(alignment: .topTrailing) {
                    FoundryRoundButton(symbol: "viewfinder", label: "Reset camera") { resetCount += 1 }.padding(9)
                }
        }
    }

    private var roomTabs: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                ForEach(orderedRooms) { item in
                    FoundryPill(title: item.name, selected: selectedRoom == item.id, symbol: item.shape.symbol) {
                        chooseRoom(item.id, nil)
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private func objectTools(_ object: FoundryPlacement) -> some View {
        HStack(spacing: 5) {
            VStack(alignment: .leading, spacing: 2) {
                Text(object.item.name).font(FoundryType.body(13, weight: .bold)).lineLimit(2)
                Text("\(Int(object.rotation.rounded()))°").font(FoundryType.micro(10)).foregroundStyle(FoundryInk.muted)
            }
            Spacer(minLength: 2)
            Menu {
                Button("Move Left", systemImage: "arrow.left") { nudge(object, x: -0.15, z: 0) }
                Button("Move Right", systemImage: "arrow.right") { nudge(object, x: 0.15, z: 0) }
                Button("Move Up", systemImage: "arrow.up") { nudge(object, x: 0, z: -0.15) }
                Button("Move Down", systemImage: "arrow.down") { nudge(object, x: 0, z: 0.15) }
                Button("Duplicate", systemImage: "plus.square.on.square") { addObject(object.item) }
                Button("Remove", systemImage: "trash", role: .destructive) { deleteObject(object.id) }
            } label: {
                Image(systemName: "ellipsis").foregroundStyle(FoundryInk.paper).frame(width: 44, height: 44)
            }
            .accessibilityLabel("Object actions")
            FoundryRoundButton(symbol: "rotate.right", label: "Rotate by 45 degrees") { rotateObject(object.id) }
            FoundryRoundButton(symbol: "xmark", label: "Deselect object") { objectID = nil }
        }
        .padding(.leading, 10)
        .padding(.trailing, 4)
        .padding(.vertical, 3)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 14))
    }

    private var actions: some View {
        HStack(spacing: 6) {
            action("Rooms", symbol: "square.split.2x1") { sheet = .rooms }
            action("Design", symbol: "swatchpalette") { sheet = .design }
            action("Objects", symbol: "cube") { sheet = .library }
            action("Walk", symbol: "figure.walk") { walking = true }
        }
    }

    private func action(_ label: String, symbol: String, perform: @escaping () -> Void) -> some View {
        Button(action: perform) {
            VStack(spacing: 6) {
                Image(systemName: symbol).font(.system(size: 17, weight: .medium)).foregroundStyle(FoundryInk.orange)
                Text(label).font(FoundryType.body(11, weight: .bold)).foregroundStyle(FoundryInk.paper)
            }
            .frame(maxWidth: .infinity, minHeight: 57)
            .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 13))
            .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(FoundryInk.stroke, lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
    }

    @ViewBuilder
    private func sheetContent(_ item: FoundryEditorSheet) -> some View {
        switch item {
        case .rooms:
            FoundryRoomsSheet(rooms: orderedRooms, selected: selectedRoom, useFeet: useFeet, select: { chooseRoom($0, nil) }, add: addRoom, move: shiftRoom, remove: removeRoom)
        case .design:
            if let room {
                FoundryRoomDesignScreen(initial: room, useFeet: useFeet, apply: updateRoom, selectObject: { chooseRoom(room.id, $0); mode = .plan })
            }
        case .library:
            FoundryLibraryScreen(store: studio, placementMode: true) { object, _ in
                sheet = nil
                addObject(object)
            }
            .presentationBackground(FoundryInk.background)
        case .export:
            FoundryExportScreen(project: project, useFeet: useFeet)
        }
    }

    private func chooseRoom(_ id: UUID, _ object: UUID?) {
        if selectedRoom != id || objectID != object { FoundryStudioSettings.tap() }
        selectedRoom = id
        objectID = object
    }

    private func commit(_ candidate: FoundryProject) {
        guard history.commit(candidate) else { return }
        publish()
    }

    private func publish() {
        let current = project
        studio.save(current, refreshDate: false)
        if let selectedRoom, current.room(id: selectedRoom) == nil {
            self.selectedRoom = current.rooms.first?.id
        }
        if let objectID, room?.object(id: objectID) == nil { self.objectID = nil }
    }

    private func undo() {
        guard history.undo() else { return }
        publish()
    }

    private func redo() {
        guard history.redo() else { return }
        publish()
    }

    private func rename() {
        let title = titleDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else { return }
        var candidate = project
        candidate.name = String(title.prefix(70))
        commit(candidate)
    }

    private func addRoom() {
        guard project.rooms.count < FoundryProject.maxRooms else { return }
        var candidate = project
        let item = FoundryGenerator.blank(name: "Room \(project.rooms.count + 1)", style: room?.style ?? .japandi)
        let id = candidate.appendAdjacent(item, after: selectedRoom)
        commit(candidate)
        chooseRoom(id, nil)
        resetCount += 1
        sheet = nil
    }

    private func shiftRoom(_ id: UUID, _ offset: Int) {
        var candidate = project
        guard candidate.moveRoom(id, by: offset) else { return }
        commit(candidate)
        resetCount += 1
    }

    private func removeRoom(_ id: UUID) {
        var candidate = project
        candidate.removeRoom(id)
        commit(candidate)
        resetCount += 1
        sheet = nil
    }

    private func updateRoom(_ changed: FoundryRoom) {
        guard let index = project.rooms.firstIndex(where: { $0.id == changed.id }) else { return }
        var candidate = project
        candidate.rooms[index] = changed
        candidate.normalize()
        commit(candidate)
        resetCount += 1
    }

    private func addObject(_ item: FoundryCatalogItem) {
        guard var room else { return }
        guard let id = room.place(item, near: objectID.flatMap { room.object(id: $0)?.point }) else {
            warning = "There is no room for \(item.name). Make more space or choose a smaller object."
            return
        }
        commitObjects(room)
        chooseRoom(room.id, id)
        mode = .plan
    }

    private func moveObject(_ roomID: UUID, _ id: UUID, _ point: FoundryPoint) {
        guard var room = project.room(id: roomID), room.moveObject(id, to: point) else { return }
        commitObjects(room)
    }

    private func nudge(_ object: FoundryPlacement, x: Double, z: Double) {
        guard var room else { return }
        guard room.moveObject(object.id, to: object.point + FoundryPoint(x: x, z: z)) else {
            warning = "This direction is blocked by a wall or another object."
            return
        }
        commitObjects(room)
    }

    private func rotateObject(_ id: UUID) {
        guard var room else { return }
        guard room.rotateObject(id, by: 45) else {
            warning = "This object needs more clearance to rotate."
            return
        }
        commitObjects(room)
    }

    private func deleteObject(_ id: UUID) {
        guard var room else { return }
        room.removeObject(id)
        commitObjects(room)
    }

    private func commitObjects(_ room: FoundryRoom) {
        guard let index = project.rooms.firstIndex(where: { $0.id == room.id }) else { return }
        var candidate = project
        candidate.rooms[index] = room
        commit(candidate)
    }
}

private struct FoundryViewportSelector: UIViewRepresentable {
    @Binding var selection: FoundryViewportMode
    @ScaledMetric(relativeTo: .subheadline) private var labelSize: CGFloat = 13

    func makeCoordinator() -> FoundryViewportSelectionRelay {
        FoundryViewportSelectionRelay(selection: $selection)
    }

    func makeUIView(context: Context) -> UISegmentedControl {
        let control = UISegmentedControl(items: FoundryViewportMode.allCases.map(\.rawValue))
        control.backgroundColor = UIColor(FoundryInk.surface)
        control.selectedSegmentTintColor = UIColor(FoundryInk.tint)
        control.accessibilityIdentifier = "studio.viewportMode"
        control.addTarget(context.coordinator, action: #selector(FoundryViewportSelectionRelay.select(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ control: UISegmentedControl, context: Context) {
        context.coordinator.selection = $selection
        let index = FoundryViewportMode.allCases.firstIndex(of: selection) ?? 0
        if control.selectedSegmentIndex != index { control.selectedSegmentIndex = index }
        let size = min(labelSize, 25.0)
        let font = UIFont(name: "DMSans-9ptRegular_SemiBold", size: size)
            ?? .systemFont(ofSize: size, weight: .semibold)
        control.setTitleTextAttributes([.font: font, .foregroundColor: UIColor(FoundryInk.muted)], for: .normal)
        control.setTitleTextAttributes([.font: font, .foregroundColor: UIColor(FoundryInk.gold)], for: .selected)
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: UISegmentedControl, context: Context) -> CGSize? {
        let width = proposal.width ?? uiView.intrinsicContentSize.width
        return CGSize(
            width: width.isFinite ? width : uiView.intrinsicContentSize.width,
            height: max(44, min(labelSize, 25.0) * 1.65 + 22)
        )
    }

    @MainActor
    final class FoundryViewportSelectionRelay: NSObject {
        var selection: Binding<FoundryViewportMode>

        init(selection: Binding<FoundryViewportMode>) {
            self.selection = selection
        }

        @objc func select(_ control: UISegmentedControl) {
            let modes = FoundryViewportMode.allCases
            guard modes.indices.contains(control.selectedSegmentIndex) else { return }
            let mode = modes[control.selectedSegmentIndex]
            guard mode != selection.wrappedValue else { return }
            FoundryStudioSettings.tap()
            selection.wrappedValue = mode
        }
    }
}
