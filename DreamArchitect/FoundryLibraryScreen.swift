import SwiftUI

struct FoundryLibraryScreen: View {
    let store: FoundryStudioStore
    var placementMode = false
    var onPlace: (FoundryCatalogItem, UUID?) -> Void
    @State private var category: FoundryCategory?
    @State private var form: FoundryForm?
    @State private var query = ""
    @State private var favoritesOnly = false
    @State private var selected: FoundryCatalogItem?
    @Environment(\.dismiss) private var dismiss
    @Environment(\.dynamicTypeSize) private var scale

    var body: some View {
        VStack(spacing: 0) {
            if placementMode { FoundrySheetTop(title: "Add an Object", caption: "Choose an object and its finish.") }
            ScrollView {
                VStack(alignment: .leading, spacing: 13) {
                    if !placementMode {
                        FoundryIntroHeading(label: "Design library", title: "Objects.", detail: "\(FoundryForm.allCases.count) forms, each available in \(FoundryMaterial.allCases.count) finishes.")
                    }
                    FoundryNativeSearchField(prompt: "Search objects and finishes", identifier: "foundry-catalog-search", text: $query)
                    filters
                    if query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !favoritesOnly && form == nil {
                        formGrid
                    } else {
                        variantGrid
                    }
                }
                .padding(.horizontal, 22)
                .padding(.top, placementMode ? 3 : 16)
                .padding(.bottom, 22)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
        }
        .background(FoundryAtmosphere())
        .sheet(item: $selected) { item in
            FoundryObjectSheet(item: item, store: store, placementMode: placementMode) { choice, project in
                selected = nil
                onPlace(choice, project)
            }
        }
    }

    private var filters: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 6) {
                FoundryPill(title: "All", selected: category == nil && !favoritesOnly) {
                    category = nil
                    form = nil
                    favoritesOnly = false
                }
                FoundryPill(title: "Favorites", selected: favoritesOnly, symbol: "heart") {
                    favoritesOnly.toggle()
                    category = nil
                    form = nil
                }
                ForEach(FoundryCategory.allCases) { group in
                    FoundryPill(title: group.title, selected: category == group, symbol: group.symbol) {
                        category = group
                        form = nil
                        favoritesOnly = false
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
    }

    private var formGrid: some View {
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(FoundryForm.allCases.filter { category == nil || $0.category == category }) { shape in
                Button { form = shape } label: {
                    FoundryObjectCard(title: shape.title, detail: "\(FoundryMaterial.allCases.count) finishes", symbol: shape.symbol, color: FoundryInk.gold)
                }
                .buttonStyle(FoundryPressBehavior())
            }
        }
    }

    private var variantGrid: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let form {
                HStack {
                    Button { self.form = nil } label: {
                        Label("All forms", systemImage: "chevron.left").font(FoundryType.body(13, weight: .semibold)).foregroundStyle(FoundryInk.orange).frame(minHeight: 44)
                    }
                    .buttonStyle(.plain)
                    Spacer()
                    Text(form.title).font(FoundryType.body(14, weight: .semibold))
                }
            }
            if matches.isEmpty {
                FoundryEmptyView(symbol: favoritesOnly ? "heart" : "magnifyingglass", title: favoritesOnly ? "No favorites here" : "No objects found", detail: favoritesOnly ? "Save finishes with the heart button in an object’s details." : "Try searching for a different object or finish.")
            } else {
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(matches) { item in
                        Button { selected = item } label: {
                            FoundryObjectCard(title: item.form.title, detail: item.finish.title, symbol: item.symbol, color: FoundryInk.hex(item.finish.hex))
                        }
                        .buttonStyle(FoundryPressBehavior())
                    }
                }
            }
        }
    }

    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 10), count: scale.isAccessibilitySize ? 1 : 2)
    }

    private var matches: [FoundryCatalogItem] {
        FoundryCatalog.search(query, category: category).filter { item in
            (!favoritesOnly || store.favorites.contains(item.id)) && (form == nil || item.form == form)
        }
    }
}

private struct FoundryObjectCard: View {
    let title: String
    let detail: String
    let symbol: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            ZStack {
                RoundedRectangle(cornerRadius: 13)
                    .fill(LinearGradient(colors: [color.opacity(0.39), color.opacity(0.11)], startPoint: .topTrailing, endPoint: .bottomLeading))
                Image(systemName: symbol)
                    .font(.system(size: 28, weight: .light))
                    .foregroundStyle(FoundryInk.paper)
                    .accessibilityHidden(true)
                Circle().fill(color).frame(width: 11, height: 11)
                    .overlay(Circle().strokeBorder(FoundryInk.paper.opacity(0.22), lineWidth: 1))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    .padding(9)
                    .accessibilityHidden(true)
            }
            .frame(height: 76)
            Text(title).font(FoundryType.body(14, weight: .bold)).foregroundStyle(FoundryInk.paper).lineLimit(1)
            Text(detail).font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
        }
        .padding(8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 15))
        .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(FoundryInk.stroke, lineWidth: 1))
        .accessibilityElement(children: .combine)
    }
}

private struct FoundryObjectSheet: View {
    let item: FoundryCatalogItem
    let store: FoundryStudioStore
    let placementMode: Bool
    let onPlace: (FoundryCatalogItem, UUID?) -> Void
    @State private var finish: FoundryMaterial?
    @AppStorage(FoundryStudioSettings.feetKey) private var useFeet = false

    var body: some View {
        VStack(spacing: 0) {
            FoundrySheetTop(title: item.form.title, caption: item.category.title)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    FoundryObjectCard(title: choice.finish.title, detail: dimensions, symbol: choice.symbol, color: FoundryInk.hex(choice.finish.hex))
                    HStack {
                        FoundryEyebrow(title: "Finish")
                        Spacer()
                        FoundryRoundButton(symbol: store.favorites.contains(choice.id) ? "heart.fill" : "heart", label: store.favorites.contains(choice.id) ? "Remove from Favorites" : "Add to Favorites") {
                            store.toggleFavorite(choice.id)
                        }
                    }
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 68), spacing: 6)], spacing: 7) {
                        ForEach(FoundryMaterial.allCases) { material in
                            Button { finish = material } label: {
                                VStack(spacing: 5) {
                                    Circle().fill(FoundryInk.hex(material.hex)).frame(width: 26, height: 26)
                                        .overlay(Circle().strokeBorder(FoundryInk.paper.opacity(0.25), lineWidth: 1))
                                    Text(material.title).font(FoundryType.body(11)).lineLimit(1)
                                }
                                .foregroundStyle(FoundryInk.paper)
                                .frame(maxWidth: .infinity, minHeight: 54)
                                .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 9))
                                .overlay(RoundedRectangle(cornerRadius: 9).strokeBorder(choice.finish == material ? FoundryInk.orange : FoundryInk.stroke, lineWidth: 1))
                            }
                            .buttonStyle(.plain)
                            .accessibilityAddTraits(choice.finish == material ? .isSelected : [])
                        }
                    }
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)
            placeButton
                .padding(.horizontal, 20)
                .padding(.vertical, 11)
        }
        .presentationBackground(FoundryInk.background)
    }

    private var choice: FoundryCatalogItem {
        FoundryCatalog.item(form: item.form, finish: finish ?? item.finish)
    }

    private var dimensions: String {
        [choice.width, choice.depth, choice.height].map { FoundryStudioSettings.length($0, useFeet: useFeet) }.joined(separator: " × ")
    }

    @ViewBuilder
    private var placeButton: some View {
        if placementMode {
            FoundryPrimaryButton(title: "Add to Room", symbol: "plus") { onPlace(choice, nil) }
        } else {
            Menu {
                Button("New Project", systemImage: "plus") { onPlace(choice, nil) }
                ForEach(store.sortedProjects) { project in
                    Button(project.name, systemImage: "square.on.square") { onPlace(choice, project.id) }
                }
            } label: {
                Label("Add to Project", systemImage: "plus")
                    .font(FoundryType.body(15, weight: .bold))
                    .foregroundStyle(FoundryInk.darkText)
                    .frame(maxWidth: .infinity, minHeight: 51)
                    .background(FoundryInk.orange, in: RoundedRectangle(cornerRadius: 15))
            }
        }
    }
}
