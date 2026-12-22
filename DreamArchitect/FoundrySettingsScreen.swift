import StoreKit
import SwiftUI

struct FoundrySettingsScreen: View {
    let gateway: FoundryGateway
    let showOnboarding: () -> Void
    let importProject: () -> Void
    @Environment(\.requestReview) private var requestReview
    @AppStorage(FoundryStudioSettings.hapticsKey) private var haptics = true
    @AppStorage(FoundryStudioSettings.gridKey) private var grid = true
    @AppStorage(FoundryStudioSettings.feetKey) private var feet = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                FoundryIntroHeading(label: "Your workspace", title: "Settings.")
                section("Studio preferences") {
                    toggle("Show plan grid", symbol: "grid", value: $grid)
                    divider
                    toggle("Haptic feedback", symbol: "waveform.path", value: $haptics)
                    divider
                    toggle("Use feet and square feet", symbol: "ruler", value: $feet)
                }
                section("Projects") {
                    Button(action: importProject) { label("Import Project", symbol: "tray.and.arrow.down") }
                    divider
                    Button(action: showOnboarding) { label("Replay Onboarding", symbol: "rectangle.on.rectangle") }
                }
                section("About") {
                    Button { requestReview() } label: { label("Rate App", symbol: "star") }
                    divider
                    Link(destination: FoundryStudioSettings.privacyURL) {
                        label("Privacy Policy", symbol: "hand.raised", accessory: "arrow.up.right")
                    }
                    divider
                    HStack(spacing: 12) {
                        Image(systemName: gateway.status.isLive ? "antenna.radiowaves.left.and.right" : "internaldrive")
                            .foregroundStyle(FoundryInk.gold).frame(width: 21)
                        Text("Studio Service")
                        Spacer()
                        Text(gateway.status.label).font(FoundryType.body(12)).foregroundStyle(FoundryInk.muted)
                    }
                    .font(FoundryType.body(15))
                    .padding(13)
                    .frame(minHeight: 49)
                }
                HStack(spacing: 9) {
                    FoundryMark(size: 30)
                    Text("Dream Architect · v\(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")")
                        .font(FoundryType.body(12))
                        .foregroundStyle(FoundryInk.muted)
                }
                .padding(.top, 5)
            }
            .padding(.horizontal, 22)
            .padding(.top, 16)
            .padding(.bottom, 22)
        }
        .scrollIndicators(.hidden)
    }

    private func section<Contents: View>(_ title: String, @ViewBuilder contents: () -> Contents) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            FoundryEyebrow(title: title)
            VStack(spacing: 0, content: contents)
                .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(FoundryInk.stroke, lineWidth: 1))
        }
    }

    private func toggle(_ title: String, symbol: String, value: Binding<Bool>) -> some View {
        Toggle(isOn: value) {
            HStack(spacing: 12) {
                Image(systemName: symbol).foregroundStyle(FoundryInk.gold).frame(width: 21)
                Text(title)
            }
        }
        .font(FoundryType.body(15))
        .tint(FoundryInk.orange)
        .padding(.horizontal, 13)
        .padding(.vertical, 7)
        .frame(minHeight: 49)
    }

    private func label(_ title: String, symbol: String, accessory: String = "chevron.right") -> some View {
        HStack(spacing: 12) {
            Image(systemName: symbol).foregroundStyle(FoundryInk.gold).frame(width: 21)
            Text(title).font(FoundryType.body(15))
            Spacer()
            Image(systemName: accessory).font(.system(size: 11, weight: .semibold)).foregroundStyle(FoundryInk.muted)
        }
        .foregroundStyle(FoundryInk.paper)
        .padding(.horizontal, 13)
        .frame(minHeight: 49)
        .contentShape(Rectangle())
    }

    private var divider: some View {
        Rectangle().fill(FoundryInk.stroke).frame(height: 1).padding(.leading, 45).padding(.trailing, 12)
    }
}
