import SwiftUI

struct FoundryStudioHome: View {
    let store: FoundryStudioStore
    let openProject: (UUID) -> Void
    let openExample: (FoundryProject) -> Void
    let newProject: () -> Void
    let showProjects: () -> Void
    let generate: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                brand
                introduction
                if let example = FoundryProject.showcase.first { feature(example) }
                shortcuts
                previews
                if !store.projects.isEmpty { recent }
            }
            .padding(.horizontal, 22)
            .padding(.top, 9)
            .padding(.bottom, 22)
        }
        .scrollIndicators(.hidden)
    }

    private var brand: some View {
        HStack(spacing: 10) {
            FoundryMark()
            Text("Dream Architect")
                .font(FoundryType.body(16, weight: .bold))
            Spacer()
            FoundryRoundButton(symbol: "plus", label: "New blank project", action: newProject)
        }
    }

    private var introduction: some View {
        VStack(alignment: .leading, spacing: 4) {
            FoundryEyebrow(title: "Your design studio")
            Text("Shape a space.")
                .font(FoundryType.display(56))
                .accessibilityAddTraits(.isHeader)
            Text("Generate, design and walk through virtual rooms.")
                .font(FoundryType.body(14))
                .foregroundStyle(FoundryInk.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func feature(_ example: FoundryProject) -> some View {
        Button { openExample(example) } label: {
            ZStack(alignment: .bottomLeading) {
                GeometryReader { proxy in
                    Image("OliveLight")
                        .resizable()
                        .scaledToFill()
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .clipped()
                }
                LinearGradient(stops: [.init(color: .black.opacity(0.82), location: 0), .init(color: .black.opacity(0.35), location: 0.41), .init(color: .clear, location: 0.72)], startPoint: .bottom, endPoint: .top)
                HStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 3) {
                        FoundryEyebrow(title: "Featured space", color: FoundryInk.gold)
                        Text(example.name).font(FoundryType.display(37))
                        Text("Open the sample project").font(FoundryType.body(13)).foregroundStyle(FoundryInk.paper.opacity(0.78))
                    }
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 16, weight: .semibold))
                        .frame(width: 44, height: 44)
                        .foregroundStyle(FoundryInk.darkText)
                        .background(FoundryInk.orange, in: Circle())
                }
                .padding(17)
            }
            .foregroundStyle(FoundryInk.paper)
            .frame(height: 236)
            .clipShape(RoundedRectangle(cornerRadius: 22))
            .overlay(RoundedRectangle(cornerRadius: 22).strokeBorder(FoundryInk.gold.opacity(0.18), lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
    }

    private var shortcuts: some View {
        HStack(spacing: 10) {
            shortcut("Generate", caption: "Start from a seed", symbol: "sparkles", color: FoundryInk.orange, action: generate)
            shortcut("My Projects", caption: "Open your workspace", symbol: "square.stack", color: FoundryInk.gold, action: showProjects)
        }
    }

    private func shortcut(_ title: String, caption: String, symbol: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 9) {
                HStack {
                    Image(systemName: symbol).font(.system(size: 19, weight: .medium)).foregroundStyle(color)
                    Spacer()
                    Image(systemName: "arrow.up.right").font(.system(size: 9, weight: .semibold)).foregroundStyle(FoundryInk.muted)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text(title).font(FoundryType.body(15, weight: .bold)).foregroundStyle(FoundryInk.paper)
                    Text(caption).font(FoundryType.body(11)).foregroundStyle(FoundryInk.muted)
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(FoundryInk.stroke, lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
    }

    private var previews: some View {
        VStack(alignment: .leading, spacing: 5) {
            FoundrySectionHeading(title: "Spaces to explore")
            HStack(spacing: 10) {
                ForEach(Array(FoundryProject.showcase.dropFirst().enumerated()), id: \.element.id) { index, example in
                    Button { openExample(example) } label: {
                        VStack(alignment: .leading, spacing: 7) {
                            GeometryReader { proxy in
                                Image(index == 0 ? "StillwaterLight" : "OchreLight")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: proxy.size.width, height: proxy.size.height)
                                    .clipped()
                            }
                            .frame(height: 116)
                            .clipShape(RoundedRectangle(cornerRadius: 13))
                            Text(example.name).font(FoundryType.body(14, weight: .bold)).foregroundStyle(FoundryInk.paper)
                            if let room = example.rooms.first {
                                Text(room.style.title).font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .buttonStyle(FoundryPressBehavior())
                }
            }
        }
    }

    private var recent: some View {
        VStack(alignment: .leading, spacing: 6) {
            FoundrySectionHeading(title: "Recently edited", link: "See all", action: showProjects)
            ForEach(store.sortedProjects.prefix(3)) { project in
                Button { openProject(project.id) } label: { FoundryProjectRow(project: project) }
                    .buttonStyle(FoundryPressBehavior())
            }
        }
    }
}

struct FoundryProjectsScreen: View {
    let store: FoundryStudioStore
    let open: (UUID) -> Void
    let add: () -> Void
    let importProject: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var search = ""
    @State private var deleting: FoundryProject?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                HStack {
                    FoundryRoundButton(symbol: "chevron.left", label: "Back") { dismiss() }
                    Spacer()
                    FoundryRoundButton(symbol: "tray.and.arrow.down", label: "Import project", action: importProject)
                    FoundryRoundButton(symbol: "plus", label: "Create project", emphasized: true, action: add)
                }
                FoundryIntroHeading(label: "Workspace", title: "My Projects", detail: "Pick up where you left off.")
                if !store.projects.isEmpty {
                    FoundryNativeSearchField(prompt: "Search projects", identifier: "foundry-project-search", text: $search)
                }
                if filtered.isEmpty {
                    FoundryEmptyView(symbol: "square.stack", title: search.isEmpty ? "Your plans start here" : "No matched projects", detail: search.isEmpty ? "Create a project or import an exported studio file." : "Try searching for a different title.")
                    if search.isEmpty { FoundryPrimaryButton(title: "Create a Project", symbol: "plus", action: add) }
                }
                ForEach(filtered) { project in
                    HStack(spacing: 5) {
                        Button { open(project.id) } label: { FoundryProjectRow(project: project, arrow: false) }
                            .buttonStyle(FoundryPressBehavior())
                        Menu {
                            Button("Duplicate", systemImage: "plus.square.on.square") { open(store.duplicate(project)) }
                            Button("Delete Project", systemImage: "trash", role: .destructive) { deleting = project }
                        } label: {
                            Image(systemName: "ellipsis").foregroundStyle(FoundryInk.muted).frame(width: 44, height: 48)
                        }
                        .accessibilityLabel("Actions for \(project.name)")
                    }
                }
            }
            .padding(.horizontal, 21)
            .padding(.vertical, 11)
        }
        .background(FoundryAtmosphere())
        .toolbar(.hidden, for: .navigationBar)
        .alert("Delete project?", isPresented: Binding(get: { deleting != nil }, set: { if !$0 { deleting = nil } }), presenting: deleting) { project in
            Button("Delete", role: .destructive) { store.remove(project.id) }
            Button("Cancel", role: .cancel) {}
        } message: { project in
            Text("“\(project.name)” will be removed from this iPhone.")
        }
    }

    private var filtered: [FoundryProject] {
        let term = search.trimmingCharacters(in: .whitespacesAndNewlines)
        return store.sortedProjects.filter { term.isEmpty || $0.name.localizedCaseInsensitiveContains(term) }
    }
}

struct FoundryProjectRow: View {
    let project: FoundryProject
    var arrow = true
    @AppStorage(FoundryStudioSettings.feetKey) private var useFeet = false

    var body: some View {
        HStack(spacing: 12) {
            FoundryPlanMiniature(project: project).frame(width: 67, height: 51)
            VStack(alignment: .leading, spacing: 4) {
                Text(project.name).font(FoundryType.body(15, weight: .bold)).foregroundStyle(FoundryInk.paper).lineLimit(1)
                let count = project.rooms.count
                let area = FoundryStudioSettings.area(project.rooms.reduce(0) { $0 + $1.area }, useFeet: useFeet)
                Text("\(count) rooms · \(area)").font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
            }
            Spacer(minLength: 0)
            if arrow { Image(systemName: "chevron.right").font(.system(size: 12, weight: .semibold)).foregroundStyle(FoundryInk.muted) }
        }
        .padding(9)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(FoundryInk.stroke, lineWidth: 1))
        .accessibilityElement(children: .combine)
    }
}
