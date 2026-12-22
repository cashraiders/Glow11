import SwiftUI
import UniformTypeIdentifiers

enum FoundryStudioTab: String, CaseIterable {
    case studio, generate, objects, settings

    var title: String {
        switch self {
        case .studio: "Studio"
        case .generate: "Generate"
        case .objects: "Objects"
        case .settings: "Settings"
        }
    }

    var symbol: String {
        switch self {
        case .studio: "square.grid.2x2"
        case .generate: "sparkles"
        case .objects: "cube"
        case .settings: "slider.horizontal.3"
        }
    }
}

enum FoundryStudioRoute: Hashable {
    case project(UUID)
    case projects
}

struct FoundryStudioRoot: View {
    @AppStorage(FoundryStudioSettings.onboardingKey) private var hasOnboarded = false
    @Environment(\.scenePhase) private var phase
    @State private var store = FoundryStudioStore()
    @State private var gateway = FoundryGateway()
    @State private var tab = FoundryStudioTab.studio
    @State private var routes: [FoundryStudioRoute] = []
    @State private var launching = true
    @State private var replayingIntro = false
    @State private var importing = false

    var body: some View {
        ZStack {
            FoundryAtmosphere()
            if launching {
                FoundrySplashView().transition(.opacity)
            } else if !hasOnboarded {
                FoundryOnboardingView { finishIntroduction() }.transition(.opacity)
            } else {
                studio.transition(.opacity)
            }
        }
        .foregroundStyle(FoundryInk.paper)
        .task {
            try? await Task.sleep(for: .milliseconds(850))
            guard !Task.isCancelled else { return }
            if ProcessInfo.processInfo.arguments.contains("--skip-onboarding") { hasOnboarded = true }
            withAnimation(.easeInOut(duration: 0.26)) { launching = false }
        }
        .task(id: phase) {
            guard phase == .active else { return }
            await gateway.maintainConnection()
        }
        .fullScreenCover(isPresented: $replayingIntro) {
            FoundryOnboardingView { replayingIntro = false }
        }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.json]) { result in handleImport(result) }
        .alert("Dream Architect", isPresented: Binding(get: { store.problem != nil }, set: { if !$0 { store.problem = nil } })) {
            Button("OK", role: .cancel) { store.problem = nil }
        } message: {
            Text(store.problem ?? "")
        }
    }

    private var studio: some View {
        NavigationStack(path: $routes) {
            Group {
                switch tab {
                case .studio:
                    FoundryStudioHome(store: store, openProject: openProject, openExample: openExample, newProject: newBlank, showProjects: { routes.append(.projects) }, generate: { switchTab(.generate) })
                case .generate:
                    FoundryGeneratorScreen(gateway: gateway, onSave: { openProject(store.duplicate($0, title: $0.name)) })
                case .objects:
                    FoundryLibraryScreen(store: store, onPlace: placeFromLibrary)
                case .settings:
                    FoundrySettingsScreen(gateway: gateway, showOnboarding: { replayingIntro = true }, importProject: { importing = true })
                }
            }
            .background(FoundryAtmosphere())
            .safeAreaInset(edge: .bottom, spacing: 0) { tabBar }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: FoundryStudioRoute.self) { route in
                switch route {
                case .project(let id):
                    if let project = store.project(id) {
                        FoundryEditorScreen(initialProject: project, studio: store)
                            .id(id)
                    } else {
                        FoundryEmptyView(symbol: "square.dashed", title: "Project unavailable", detail: "Open a space from your studio.")
                    }
                case .projects:
                    FoundryProjectsScreen(store: store, open: openProject, add: newBlank, importProject: { importing = true })
                }
            }
        }
    }

    private var tabBar: some View {
        HStack(spacing: 5) {
            ForEach(FoundryStudioTab.allCases, id: \.self) { item in
                Button { switchTab(item) } label: {
                    VStack(spacing: 5) {
                        Image(systemName: item.symbol)
                            .font(.system(size: 18, weight: tab == item ? .semibold : .regular))
                        Text(item.title).font(FoundryType.body(10, weight: .semibold))
                    }
                    .foregroundStyle(tab == item ? FoundryInk.gold : FoundryInk.muted)
                    .frame(maxWidth: .infinity, minHeight: 55)
                    .background(tab == item ? FoundryInk.tint.opacity(0.55) : Color.clear, in: RoundedRectangle(cornerRadius: 13))
                }
                .buttonStyle(FoundryPressBehavior())
                .accessibilityAddTraits(tab == item ? .isSelected : [])
            }
        }
        .padding(.horizontal, 12)
        .padding(.top, 7)
        .padding(.bottom, 3)
        .background(FoundryInk.background.overlay(alignment: .top) {
            Rectangle().fill(FoundryInk.stroke).frame(height: 1)
        }.ignoresSafeArea(edges: .bottom))
    }

    private func finishIntroduction() {
        withAnimation(.easeInOut(duration: 0.26)) { hasOnboarded = true }
    }

    private func switchTab(_ value: FoundryStudioTab) {
        guard tab != value else { return }
        FoundryStudioSettings.tap()
        tab = value
    }

    private func openProject(_ id: UUID) {
        routes.append(.project(id))
    }

    private func openExample(_ example: FoundryProject) {
        openProject(store.openExample(example))
    }

    private func newBlank() {
        let room = FoundryGenerator.blank(name: "Main Room", style: .japandi)
        openProject(store.save(FoundryProject(name: "Untitled Space", rooms: [room])))
    }

    private func placeFromLibrary(_ object: FoundryCatalogItem, projectID: UUID?) {
        var project = projectID.flatMap { store.project($0) }
        if project == nil {
            let room = FoundryGenerator.blank(name: "Main Room", style: .japandi)
            project = FoundryProject(name: "Untitled Space", rooms: [room])
        }
        guard var project, !project.rooms.isEmpty, project.rooms[0].place(object) != nil else {
            store.problem = "There is no space for this object in the first room. Open the project to place it in a different room."
            return
        }
        openProject(store.save(project))
    }

    private func handleImport(_ result: Result<URL, Error>) {
        do {
            openProject(try store.importProject(from: result.get()))
        } catch {
            store.problem = (error as? FoundryTransferFailure)?.localizedDescription ?? "Choose a JSON project exported from Dream Architect."
        }
    }
}

struct FoundrySplashView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            FoundryAtmosphere()
            VStack(spacing: 17) {
                FoundryMark(size: 64)
                Text("Dream Architect").font(FoundryType.display(46))
                TimelineView(.animation(minimumInterval: 1.0 / 30, paused: reduceMotion)) { timeline in
                    let angle = reduceMotion ? 0 : timeline.date.timeIntervalSinceReferenceDate * 210
                    Circle()
                        .trim(from: 0, to: 0.74)
                        .stroke(AngularGradient(colors: [FoundryInk.orange.opacity(0.08), FoundryInk.gold], center: .center), style: StrokeStyle(lineWidth: 2, lineCap: .round))
                        .rotationEffect(.degrees(angle.truncatingRemainder(dividingBy: 360)))
                        .frame(width: 23, height: 23)
                }
                .padding(.top, 6)
                .accessibilityLabel("Loading studio")
            }
        }
    }
}

struct FoundryOnboardingView: View {
    struct Chapter {
        let image: String
        let tag: String
        let title: String
        let detail: String
    }

    static let chapters = [
        Chapter(image: "OliveLight", tag: "The studio", title: "Spaces worth\nimagining.", detail: "Create virtual interiors with architectural styles, tactile materials and light that changes the mood."),
        Chapter(image: "OchreLight", tag: "The workshop", title: "Start with\na possibility.", detail: "Roll a new room, then reshape the plan and make it your own with objects from the library."),
        Chapter(image: "StillwaterLight", tag: "The walkthrough", title: "Step inside\nyour design.", detail: "Explore your rooms at eye level, then share a render, floor plan or editable project.")
    ]

    @State private var selected = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let finish: () -> Void

    var body: some View {
        GeometryReader { proxy in
            let chapter = Self.chapters[selected]
            ScrollView {
                VStack(spacing: 0) {
                    artwork(chapter, height: max(250, proxy.size.height * 0.54))
                    details(chapter)
                }
                .frame(minHeight: proxy.size.height, alignment: .top)
            }
            .scrollIndicators(.hidden)
            .ignoresSafeArea(edges: .top)
        }
        .background(FoundryInk.background.ignoresSafeArea())
        .foregroundStyle(FoundryInk.paper)
    }

    private func artwork(_ chapter: Chapter, height: CGFloat) -> some View {
        GeometryReader { geometry in
            Image(chapter.image)
                .resizable()
                .scaledToFill()
                .frame(width: geometry.size.width, height: height)
                .clipped()
                .overlay {
                    LinearGradient(stops: [.init(color: .black.opacity(0.48), location: 0), .init(color: .clear, location: 0.33), .init(color: .clear, location: 0.65), .init(color: FoundryInk.background, location: 1)], startPoint: .top, endPoint: .bottom)
                }
        }
        .frame(height: height)
        .overlay(alignment: .top) {
            HStack(spacing: 9) {
                FoundryMark(size: 34)
                Text("Dream Architect").font(FoundryType.body(14, weight: .bold))
                Spacer()
                Button("Skip", action: finish)
                    .font(FoundryType.body(14, weight: .semibold))
                    .foregroundStyle(FoundryInk.paper)
                    .padding(.horizontal, 13)
                    .frame(minHeight: 44)
                    .background(.black.opacity(0.32), in: Capsule())
            }
            .padding(.horizontal, 24)
            .padding(.top, 68)
        }
    }

    private func details(_ chapter: Chapter) -> some View {
        VStack(alignment: .leading, spacing: 13) {
            FoundryEyebrow(title: chapter.tag)
            Text(chapter.title).font(FoundryType.display(58)).lineSpacing(-4).accessibilityAddTraits(.isHeader)
            Text(chapter.detail)
                .font(FoundryType.body(15))
                .foregroundStyle(FoundryInk.muted)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 6) {
                ForEach(Self.chapters.indices, id: \.self) { index in
                    let isHighlighted = index == min(selected, 1)
                    Button { turn(to: index) } label: {
                        Capsule().fill(isHighlighted ? FoundryInk.orange : FoundryInk.stroke)
                            .frame(width: isHighlighted ? 24 : 7, height: 5)
                            .frame(minWidth: 23, minHeight: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Page \(index + 1) of \(Self.chapters.count)")
                    .accessibilityAddTraits(index == selected ? .isSelected : [])
                }
                Spacer()
            }
            FoundryPrimaryButton(title: selected == Self.chapters.count - 1 ? "Enter the Studio" : "Continue", symbol: "arrow.right") {
                if selected == Self.chapters.count - 1 { finish() } else { turn(to: selected + 1) }
            }
        }
        .padding(.horizontal, 26)
        .padding(.top, 1)
        .padding(.bottom, 17)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func turn(to index: Int) {
        FoundryStudioSettings.tap()
        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.22)) { selected = index }
    }
}
