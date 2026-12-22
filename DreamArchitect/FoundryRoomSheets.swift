import SwiftUI
import UIKit

struct FoundryRoomsSheet: View {
    let rooms: [FoundryRoom]
    let selected: UUID?
    let useFeet: Bool
    let select: (UUID) -> Void
    let add: () -> Void
    let move: (UUID, Int) -> Void
    let remove: (UUID) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var removing: FoundryRoom?

    var body: some View {
        VStack(spacing: 0) {
            FoundrySheetTop(title: "Rooms", caption: "Adjacent rooms are linked by walkable passages.")
            ScrollView {
                VStack(spacing: 7) {
                    ForEach(Array(rooms.enumerated()), id: \.element.id) { index, room in
                        HStack(spacing: 2) {
                            Button {
                                select(room.id)
                                dismiss()
                            } label: {
                                HStack(spacing: 11) {
                                    Image(systemName: room.shape.symbol).foregroundStyle(FoundryInk.gold).frame(width: 26)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(room.name).font(FoundryType.body(15, weight: .bold)).foregroundStyle(FoundryInk.paper)
                                        Text("\(room.shape.title) · \(FoundryStudioSettings.area(room.area, useFeet: useFeet))").font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
                                    }
                                    Spacer()
                                    if room.id == selected {
                                        Image(systemName: "checkmark").font(.system(size: 12, weight: .bold)).foregroundStyle(FoundryInk.gold)
                                    }
                                }
                                .padding(.leading, 10)
                                .frame(minHeight: 55)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            if rooms.count > 1 {
                                Menu {
                                    if index > 0 {
                                        Button("Move Room Left", systemImage: "arrow.left") { move(room.id, -1) }
                                    }
                                    if index < rooms.count - 1 {
                                        Button("Move Room Right", systemImage: "arrow.right") { move(room.id, 1) }
                                    }
                                    Button("Remove Room", systemImage: "trash", role: .destructive) { removing = room }
                                } label: {
                                    Image(systemName: "ellipsis").foregroundStyle(FoundryInk.orange).frame(width: 44, height: 44)
                                }
                                .accessibilityLabel("Actions for \(room.name)")
                            }
                        }
                        .padding(.trailing, 5)
                        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 13))
                        .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(FoundryInk.stroke, lineWidth: 1))
                    }
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)
            if rooms.count < FoundryProject.maxRooms {
                FoundryPrimaryButton(title: "Add Connected Room", symbol: "plus", action: add)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 11)
            }
        }
        .presentationBackground(FoundryInk.background)
        .alert("Remove room?", isPresented: Binding(get: { removing != nil }, set: { if !$0 { removing = nil } }), presenting: removing) { room in
            Button("Remove", role: .destructive) { remove(room.id) }
            Button("Cancel", role: .cancel) {}
        } message: { room in
            Text("Remove “\(room.name)” and its objects from this project? You can undo this in the editor.")
        }
    }
}

struct FoundryRoomDesignScreen: View {
    let useFeet: Bool
    let apply: (FoundryRoom) -> Void
    let selectObject: (UUID) -> Void
    @State private var draft: FoundryRoom
    @State private var confirmTrim = false
    @Environment(\.dismiss) private var dismiss

    init(initial: FoundryRoom, useFeet: Bool, apply: @escaping (FoundryRoom) -> Void, selectObject: @escaping (UUID) -> Void) {
        self.useFeet = useFeet
        self.apply = apply
        self.selectObject = selectObject
        _draft = State(initialValue: initial)
    }

    var body: some View {
        VStack(spacing: 0) {
            FoundrySheetTop(title: "Room Design", caption: "Shape, surfaces and atmosphere")
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    FoundryField(title: "Room name", symbol: "pencil", text: $draft.name)
                    choices("Geometry", options: FoundryShape.allCases, value: draft.shape) { draft.shape = $0 }
                    dimensions
                    choices("Architectural style", options: FoundryStyle.allCases, value: draft.style) { draft.applyStyle($0) }
                    materials("Floor finish", value: $draft.floor)
                    materials("Wall finish", value: $draft.wall)
                    choices("Lighting", options: FoundryLighting.allCases, value: draft.lighting) { draft.lighting = $0 }
                    choices("Weather", options: FoundryWeather.allCases, value: draft.weather) { draft.weather = $0 }
                    if !draft.objects.isEmpty { objectList }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 15)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
            FoundryPrimaryButton(title: "Apply Room Design", symbol: "checkmark") { applyDraft() }
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
        }
        .presentationBackground(FoundryInk.background)
        .confirmationDialog("Some objects no longer fit", isPresented: $confirmTrim, titleVisibility: .visible) {
            Button("Apply and Remove Unfitted Objects", role: .destructive) { finish() }
            Button("Keep Editing", role: .cancel) {}
        } message: {
            Text("You can undo the room edit from the editor.")
        }
    }

    private var dimensions: some View {
        VStack(spacing: 8) {
            dimension("Width", value: $draft.width, range: FoundryRoom.widthRange)
            dimension("Depth", value: $draft.depth, range: FoundryRoom.depthRange)
            dimension("Ceiling", value: $draft.height, range: FoundryRoom.heightRange)
        }
        .padding(12)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(FoundryInk.stroke, lineWidth: 1))
    }

    private func dimension(_ title: String, value: Binding<Double>, range: ClosedRange<Double>) -> some View {
        VStack(spacing: 2) {
            HStack {
                Text(title).font(FoundryType.body(13, weight: .semibold))
                Spacer()
                Text(FoundryStudioSettings.length(value.wrappedValue, useFeet: useFeet))
                    .font(FoundryType.micro(11)).foregroundStyle(FoundryInk.gold)
            }
            .accessibilityHidden(true)
            FoundryDimensionSlider(value: value, range: range, title: title, useFeet: useFeet)
        }
    }

    private func choices<T: FoundryChoice>(_ title: String, options: [T], value: T, pick: @escaping (T) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            FoundryEyebrow(title: title)
            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    ForEach(options) { item in
                        FoundryPill(title: item.title, selected: value.rawValue == item.rawValue, symbol: item.symbol) { pick(item) }
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }

    private func materials(_ title: String, value: Binding<FoundryMaterial>) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            FoundryEyebrow(title: title)
            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    ForEach(FoundryMaterial.allCases) { material in
                        Button { value.wrappedValue = material } label: {
                            HStack(spacing: 6) {
                                Circle().fill(FoundryInk.hex(material.hex)).frame(width: 15, height: 15)
                                    .overlay(Circle().strokeBorder(FoundryInk.paper.opacity(0.35), lineWidth: 1))
                                Text(material.title).font(FoundryType.body(13, weight: .semibold))
                            }
                            .foregroundStyle(FoundryInk.paper)
                            .padding(.horizontal, 10)
                            .frame(minHeight: 40)
                            .background(FoundryInk.surface, in: Capsule())
                            .overlay(Capsule().strokeBorder(value.wrappedValue == material ? FoundryInk.orange : FoundryInk.stroke, lineWidth: 1))
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(value.wrappedValue == material ? .isSelected : [])
                    }
                }
            }
            .scrollIndicators(.hidden)
        }
    }

    private var objectList: some View {
        VStack(alignment: .leading, spacing: 7) {
            FoundryEyebrow(title: "Objects in this room")
            ForEach(draft.objects) { object in
                Button {
                    selectObject(object.id)
                    dismiss()
                } label: {
                    HStack {
                        Image(systemName: object.item.symbol).foregroundStyle(FoundryInk.gold).frame(width: 23)
                        Text(object.item.name).font(FoundryType.body(13))
                        Spacer()
                        Image(systemName: "chevron.right").font(.system(size: 9, weight: .medium)).foregroundStyle(FoundryInk.muted)
                    }
                    .foregroundStyle(FoundryInk.paper)
                    .padding(.horizontal, 10)
                    .frame(minHeight: 41)
                    .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 9))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func applyDraft() {
        var normalized = draft
        normalized.normalize()
        if normalized.objects.count < draft.objects.count { confirmTrim = true } else { finish() }
    }

    private func finish() {
        apply(draft)
        dismiss()
    }
}

private struct FoundryDimensionSlider: UIViewRepresentable {
    @Binding var value: Double
    let range: ClosedRange<Double>
    let title: String
    let useFeet: Bool
    @Environment(\.isEnabled) private var isEnabled

    func makeUIView(context: Context) -> FoundryDimensionControl {
        let control = FoundryDimensionControl()
        control.minimumTrackTintColor = UIColor(FoundryInk.orange)
        control.maximumTrackTintColor = UIColor(FoundryInk.stroke)
        control.thumbTintColor = UIColor(FoundryInk.paper)
        control.isContinuous = true
        control.isAccessibilityElement = true
        control.addTarget(context.coordinator, action: #selector(Coordinator.didAdjust(_:)), for: .valueChanged)
        return control
    }

    func updateUIView(_ control: FoundryDimensionControl, context: Context) {
        context.coordinator.slider = self
        let upperBound = tick(for: range.upperBound)
        let lowerBound = tick(for: range.lowerBound)
        if control.maximumValue != upperBound { control.maximumValue = upperBound }
        if control.minimumValue != lowerBound { control.minimumValue = lowerBound }
        control.isEnabled = isEnabled
        control.accessibilityIdentifier = "RoomDimension.\(title)"
        control.accessibilityLabel = title
        control.accessibilityValue = spokenValue(for: value)
        let next = tick(for: value)
        if control.value != next { control.setValue(next, animated: false) }
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: FoundryDimensionControl, context: Context) -> CGSize? {
        guard let width = proposal.width, width.isFinite else { return nil }
        return CGSize(width: width, height: 44)
    }

    func makeCoordinator() -> Coordinator { Coordinator(slider: self) }

    private func tick(for meters: Double) -> Float {
        let bounded = FoundryPlanGeometry.clamp(meters, to: range, default: range.lowerBound)
        return Float((bounded * 10).rounded())
    }

    private func spokenValue(for meters: Double) -> String {
        Measurement(value: meters, unit: UnitLength.meters)
            .converted(to: useFeet ? .feet : .meters)
            .formatted(.measurement(width: .wide, usage: .asProvided,
                                    numberFormatStyle: .number.precision(.fractionLength(0...1)))
                .locale(Locale(identifier: "en_US")))
    }

    @MainActor
    final class Coordinator: NSObject {
        var slider: FoundryDimensionSlider

        init(slider: FoundryDimensionSlider) { self.slider = slider }

        @objc func didAdjust(_ control: FoundryDimensionControl) {
            let tick = control.value.rounded()
            if control.value != tick { control.setValue(tick, animated: false) }
            let meters = Double(tick) / 10
            control.accessibilityValue = slider.spokenValue(for: meters)
            if slider.value != meters { slider.value = meters }
        }
    }
}

private final class FoundryDimensionControl: UISlider {
    override func accessibilityIncrement() { adjustAccessibility(by: 1) }

    override func accessibilityDecrement() { adjustAccessibility(by: -1) }

    private func adjustAccessibility(by step: Float) {
        guard isEnabled else { return }
        let next = max(minimumValue, min(maximumValue, value.rounded() + step))
        guard next != value else { return }
        setValue(next, animated: true)
        sendActions(for: .valueChanged)
    }
}
