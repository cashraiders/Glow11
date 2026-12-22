import SwiftUI

struct FoundryGeneratorScreen: View {
    let gateway: FoundryGateway
    let onSave: (FoundryProject) -> Void
    @State private var style: FoundryStyle?
    @State private var shape: FoundryShape?
    @State private var seedText = ""
    @State private var roomCount = 1
    @State private var draft: FoundryProject?
    @State private var draftSeed: UInt32?
    @State private var brief: FoundryDailyBrief?
    @State private var busy = false
    @State private var seedProblem = false
    @State private var inspecting = false

    var body: some View {
        ScrollViewReader { reader in
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    FoundryIntroHeading(label: "Procedural workshop", title: "Make a space.", detail: "Choose a style and room shape, then generate a space you can edit.")
                    dailyCard
                    selectors
                    FoundryPrimaryButton(title: generateLabel, symbol: "sparkles") {
                        Task { await generate() }
                    }
                    .disabled(busy)
                    if let draft { result(draft).id("generated-space") }
                }
                .padding(.horizontal, 22)
                .padding(.top, 16)
                .padding(.bottom, 22)
            }
            .scrollIndicators(.hidden)
            .scrollDismissesKeyboard(.interactively)
            .onChange(of: draft) { _, project in
                guard project != nil else { return }
                withAnimation(.easeInOut(duration: 0.26)) { reader.scrollTo("generated-space", anchor: .bottom) }
            }
        }
        .task {
            if brief == nil { brief = await gateway.dailyChallenge() }
        }
        .alert("Check the seed", isPresented: $seedProblem) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Enter a whole number between 0 and 4,294,967,295, or leave the field empty.")
        }
        .fullScreenCover(isPresented: $inspecting) {
            if let draft { FoundryWalkthroughScreen(project: draft) }
        }
    }

    private var dailyCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            FoundryEyebrow(title: "Daily brief", symbol: "sun.max")
            if let brief {
                Text(brief.title).font(FoundryType.display(33))
                Text(brief.prompt).font(FoundryType.body(13)).foregroundStyle(FoundryInk.muted)
                Button { useBrief(brief) } label: {
                    Label("Generate today’s space", systemImage: "arrow.right")
                        .font(FoundryType.body(13, weight: .bold))
                        .foregroundStyle(FoundryInk.gold)
                        .padding(.vertical, 6)
                        .frame(minHeight: 34)
                }
                .buttonStyle(.plain)
            } else {
                ProgressView().tint(FoundryInk.gold).padding(.vertical, 10)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 19).fill(LinearGradient(colors: [FoundryInk.tint, FoundryInk.surface], startPoint: .topLeading, endPoint: .bottomTrailing))
        }
        .overlay(RoundedRectangle(cornerRadius: 19).strokeBorder(FoundryInk.gold.opacity(0.24), lineWidth: 1))
    }

    private var selectors: some View {
        VStack(alignment: .leading, spacing: 13) {
            FoundryEyebrow(title: "Architectural style")
            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    FoundryPill(title: "Surprise me", selected: style == nil) { style = nil }
                    ForEach(FoundryStyle.allCases) { choice in
                        FoundryPill(title: choice.title, selected: style == choice, symbol: choice.symbol) { style = choice }
                    }
                }
            }
            .scrollIndicators(.hidden)
            FoundryEyebrow(title: "Floor geometry")
            ScrollView(.horizontal) {
                HStack(spacing: 6) {
                    FoundryPill(title: "Any shape", selected: shape == nil) { shape = nil }
                    ForEach(FoundryShape.allCases) { choice in
                        FoundryPill(title: choice.title, selected: shape == choice, symbol: choice.symbol) { shape = choice }
                    }
                }
            }
            .scrollIndicators(.hidden)
            Stepper(value: $roomCount, in: 1...5) {
                HStack(spacing: 9) {
                    Image(systemName: "square.split.2x1").foregroundStyle(FoundryInk.gold)
                    Text(roomCount == 1 ? "1 room" : "\(roomCount) connected rooms")
                        .font(FoundryType.body(14, weight: .semibold))
                }
            }
            .padding(.horizontal, 12)
            .frame(minHeight: 47)
            .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 13))
            .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(FoundryInk.stroke, lineWidth: 1))
            FoundryField(title: "Seed (optional)", symbol: "number", text: $seedText, keyboard: .numberPad)
        }
    }

    private func result(_ project: FoundryProject) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            FoundryEyebrow(title: "Generated space")
            FoundryWorldView(project: project, mode: .orbit)
                .frame(height: 206)
                .clipShape(RoundedRectangle(cornerRadius: 17))
                .accessibilityLabel("Interactive 3D preview of \(project.name)")
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(project.name).font(FoundryType.display(34))
                    if let draftSeed { Text("Seed \(String(draftSeed))").font(FoundryType.micro()).foregroundStyle(FoundryInk.muted) }
                }
                Spacer()
                FoundryRoundButton(symbol: "figure.walk", label: "Explore generated space") { inspecting = true }
            }
            FoundryPrimaryButton(title: "Save and Edit", symbol: "pencil") { onSave(project) }
        }
        .padding(13)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 21))
        .overlay(RoundedRectangle(cornerRadius: 21).strokeBorder(FoundryInk.stroke, lineWidth: 1))
    }

    private func generate() async {
        let text = seedText.trimmingCharacters(in: .whitespacesAndNewlines)
        if let number = UInt32(text) {
            show(seed: number, style: style, shape: shape)
        } else if text.isEmpty {
            busy = true
            let seed = await gateway.randomSeed()
            show(seed: seed, style: style, shape: shape)
            busy = false
        } else {
            seedProblem = true
        }
    }

    private func useBrief(_ item: FoundryDailyBrief) {
        seedText = String(item.seed)
        style = nil
        shape = nil
        roomCount = 1
        show(seed: item.seed, style: nil, shape: nil)
    }

    private var generateLabel: String {
        if busy { return "Generating…" }
        if draft == nil { return "Generate a Space" }
        return seedText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Generate Again" : "Generate From Seed"
    }

    private func show(seed: UInt32, style: FoundryStyle?, shape: FoundryShape?) {
        FoundryStudioSettings.tap()
        let project = FoundryGenerator.generate(seed: seed, style: style, shape: shape, roomCount: roomCount)
        draftSeed = seed
        draft = project
    }
}
