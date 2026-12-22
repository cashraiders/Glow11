import SceneKit
import SwiftUI

struct FoundryWalkthroughScreen: View {
    let project: FoundryProject

    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @State private var cameraView: SCNView?
    @State private var activeRoom: UUID?
    @State private var resetIndex = 0
    @State private var stepIndex = 0
    @State private var movement = CGPoint.zero
    @State private var discreteStep = CGPoint.zero
    @State private var photo: FoundryWorldPhoto?

    private var roomTitle: String {
        project.rooms.first { $0.id == activeRoom }?.name ?? project.rooms.first?.name ?? "Walkthrough"
    }

    var body: some View {
        ZStack {
            FoundryWorldView(
                project: project, mode: .walk, reset: resetIndex, focus: activeRoom,
                movement: movement, step: discreteStep, stepSerial: stepIndex,
                interactive: scenePhase == .active && photo == nil,
                onSceneView: { cameraView = $0 }
            )
            .ignoresSafeArea()

            LinearGradient(
                stops: [
                    .init(color: Color.black.opacity(0.75), location: 0),
                    .init(color: .clear, location: 0.22),
                    .init(color: .clear, location: 0.62),
                    .init(color: Color.black.opacity(0.80), location: 1)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .allowsHitTesting(false)

            reticle
                .allowsHitTesting(false)

            VStack {
                topBar
                Spacer()
                controls
            }
            .padding(.horizontal, 22)
            .padding(.top, 12)
            .padding(.bottom, 14)
        }
        .background(FoundryInk.background)
        .preferredColorScheme(.dark)
        .statusBarHidden()
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { movement = .zero }
        }
        .sheet(item: $photo) { shot in
            FoundryWorldPhotoShare(image: shot.image)
                .presentationDetents([.medium, .large])
        }
    }

    private var topBar: some View {
        HStack(spacing: 12) {
            action("xmark", label: "Close walkthrough") { dismiss() }

            VStack(alignment: .leading, spacing: 5) {
                Text("WALKTHROUGH")
                    .font(FoundryType.body(10, weight: .semibold))
                    .tracking(2.4)
                    .foregroundStyle(FoundryInk.gold)
                Text(roomTitle)
                    .font(FoundryType.display(25))
                    .foregroundStyle(FoundryInk.paper)
                    .lineLimit(1)
                    .minimumScaleFactor(0.76)
            }
            .accessibilityAddTraits(.isHeader)

            Spacer(minLength: 4)

            if project.rooms.count > 1 {
                Menu {
                    ForEach(project.rooms, id: \.id) { room in
                        Button(room.name) { selectRoom(room.id) }
                    }
                } label: {
                    actionGlyph("square.on.square")
                }
                .accessibilityLabel("Go to room")
            }

            action("camera", label: "Share a photo") { takePhoto() }
                .disabled(cameraView == nil)
        }
    }

    private var controls: some View {
        HStack(alignment: .bottom) {
            FoundryWalkPad(movement: $movement, step: { direction in
                discreteStep = direction
                stepIndex += 1
            })

            Spacer()

            VStack(alignment: .trailing, spacing: 14) {
                action("location.north.line", label: "Reset view") {
                    movement = .zero
                    resetIndex += 1
                }
                Text("Drag to look")
                    .font(FoundryType.body(12, weight: .semibold))
                    .foregroundStyle(FoundryInk.paper)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(.black.opacity(0.37), in: Capsule())
                    .allowsHitTesting(false)
            }
        }
    }

    private var reticle: some View {
        Circle()
            .strokeBorder(FoundryInk.paper.opacity(0.68), lineWidth: 1)
            .frame(width: 8, height: 8)
            .accessibilityHidden(true)
    }

    private func action(_ symbol: String, label: String, _ handler: @escaping () -> Void) -> some View {
        Button(action: handler) {
            actionGlyph(symbol)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    private func actionGlyph(_ symbol: String) -> some View {
        Image(systemName: symbol)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(FoundryInk.paper)
            .frame(width: 44, height: 44)
            .background(.black.opacity(0.50), in: Circle())
            .overlay(Circle().strokeBorder(FoundryInk.paper.opacity(0.18), lineWidth: 1))
            .contentShape(Circle())
    }

    private func selectRoom(_ id: UUID) {
        activeRoom = id
        movement = .zero
        resetIndex += 1
    }

    private func takePhoto() {
        guard let cameraView else { return }
        photo = FoundryWorldPhoto(image: cameraView.snapshot())
    }
}

private struct FoundryWalkPad: View {
    @Binding var movement: CGPoint
    let step: (CGPoint) -> Void

    private let radius: CGFloat = 57
    private let throwRadius: CGFloat = 34

    var body: some View {
        VStack(spacing: 7) {
            ZStack {
                Circle()
                    .fill(.black.opacity(0.46))
                Circle()
                    .strokeBorder(FoundryInk.paper.opacity(0.19), lineWidth: 1)
                Circle()
                    .strokeBorder(FoundryInk.gold.opacity(0.22), style: StrokeStyle(lineWidth: 1, dash: [3, 5]))
                    .padding(18)
                padMark("chevron.up").offset(y: -44)
                padMark("chevron.down").offset(y: 44)
                padMark("chevron.left").offset(x: -44)
                padMark("chevron.right").offset(x: 44)
                Circle()
                    .fill(FoundryInk.gold.opacity(movement == .zero ? 0.71 : 0.92))
                    .frame(width: 33, height: 33)
                    .shadow(color: FoundryInk.orange.opacity(0.34), radius: 8, y: 1)
                    .offset(x: movement.x * throwRadius, y: movement.y * throwRadius)
            }
            .frame(width: radius * 2, height: radius * 2)
            .contentShape(Circle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { updatePad($0.location) }
                    .onEnded { _ in movement = .zero }
            )
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Move")
            .accessibilityHint("Use actions to take a step")
            .accessibilityAction(named: Text("Step forward")) { step(CGPoint(x: 0, y: -1)) }
            .accessibilityAction(named: Text("Step backward")) { step(CGPoint(x: 0, y: 1)) }
            .accessibilityAction(named: Text("Step left")) { step(CGPoint(x: -1, y: 0)) }
            .accessibilityAction(named: Text("Step right")) { step(CGPoint(x: 1, y: 0)) }

            Text("Hold to move")
                .font(FoundryType.body(11, weight: .medium))
                .foregroundStyle(FoundryInk.paper.opacity(0.84))
                .accessibilityHidden(true)
        }
    }

    private func padMark(_ symbol: String) -> some View {
        Image(systemName: symbol)
            .font(.system(size: 10, weight: .semibold))
            .foregroundStyle(FoundryInk.paper.opacity(0.7))
            .accessibilityHidden(true)
    }

    private func updatePad(_ location: CGPoint) {
        let dx = location.x - radius
        let dy = location.y - radius
        let scale = max(throwRadius, hypot(dx, dy))
        movement = CGPoint(x: dx / scale, y: dy / scale)
    }
}

private struct FoundryWorldPhoto: Identifiable {
    let id = UUID()
    let image: UIImage
}

private struct FoundryWorldPhotoShare: UIViewControllerRepresentable {
    let image: UIImage

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [image], applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
