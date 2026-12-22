import CoreText
import SwiftUI
import UIKit

enum FoundryInk {
    static let background = Color(red: 0.075, green: 0.071, blue: 0.078)
    static let surface = Color(red: 0.117, green: 0.109, blue: 0.112)
    static let raised = Color(red: 0.158, green: 0.146, blue: 0.145)
    static let stroke = Color(red: 0.236, green: 0.215, blue: 0.210)
    static let muted = Color(red: 0.675, green: 0.638, blue: 0.607)
    static let paper = Color(red: 0.972, green: 0.936, blue: 0.893)
    static let orange = Color(red: 1.0, green: 0.535, blue: 0.302)
    static let gold = Color(red: 0.978, green: 0.762, blue: 0.447)
    static let darkText = Color(red: 0.137, green: 0.075, blue: 0.050)
    static let tint = Color(red: 0.318, green: 0.195, blue: 0.140)

    static func hex(_ value: UInt32) -> Color {
        Color(red: Double(value >> 16 & 255) / 255, green: Double(value >> 8 & 255) / 255, blue: Double(value & 255) / 255)
    }
}

enum FoundryType {
    static func register() {
        for name in ["InstrumentSerif-Regular", "DMSans"] {
            guard let url = Bundle.main.url(forResource: name, withExtension: "ttf") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }

    static func display(_ size: CGFloat) -> Font {
        .custom("InstrumentSerif-Regular", size: size, relativeTo: .title)
    }

    static func body(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .custom("DMSans-9ptRegular", size: size, relativeTo: .body).weight(weight)
    }

    static func micro(_ size: CGFloat = 10) -> Font {
        .system(size: size, weight: .semibold, design: .monospaced)
    }
}

struct FoundryRoundButton: View {
    let symbol: String
    let label: String
    var emphasized = false
    var diameter: CGFloat = 44
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(emphasized ? FoundryInk.darkText : FoundryInk.paper)
                .frame(width: diameter, height: diameter)
                .background(emphasized ? FoundryInk.orange : FoundryInk.surface, in: Circle())
                .overlay(Circle().strokeBorder(emphasized ? .clear : FoundryInk.stroke, lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
        .accessibilityLabel(label)
    }
}

struct FoundryPressBehavior: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.76 : 1)
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

struct FoundryPrimaryButton: View {
    let title: String
    var symbol = "arrow.up.right"
    var prominent = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Text(title)
                    .font(FoundryType.body(15, weight: .bold))
                Spacer(minLength: 4)
                Image(systemName: symbol)
                    .font(.system(size: 14, weight: .semibold))
            }
            .foregroundStyle(prominent ? FoundryInk.darkText : FoundryInk.paper)
            .padding(.horizontal, 18)
            .frame(minHeight: 52)
            .background(prominent ? FoundryInk.orange : FoundryInk.raised, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(prominent ? .clear : FoundryInk.stroke, lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
    }
}

struct FoundryMark: View {
    var size: CGFloat = 39

    var body: some View {
        Image(systemName: "cube.transparent")
            .font(.system(size: size * 0.5, weight: .medium))
            .foregroundStyle(FoundryInk.gold)
            .frame(width: size, height: size)
            .background(FoundryInk.tint.opacity(0.55), in: RoundedRectangle(cornerRadius: size * 0.28))
            .overlay(RoundedRectangle(cornerRadius: size * 0.28).strokeBorder(FoundryInk.gold.opacity(0.32), lineWidth: 1))
            .accessibilityHidden(true)
    }
}

struct FoundryEyebrow: View {
    let title: String
    var symbol: String?
    var color = FoundryInk.gold

    var body: some View {
        HStack(spacing: 6) {
            if let symbol { Image(systemName: symbol).font(.system(size: 10, weight: .semibold)) }
            Text(title.uppercased())
                .font(FoundryType.micro())
                .tracking(1.7)
        }
        .foregroundStyle(color)
    }
}

struct FoundrySectionHeading: View {
    let title: String
    var link: String?
    var action: (() -> Void)?

    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title).font(FoundryType.display(32)).foregroundStyle(FoundryInk.paper)
            Spacer()
            if let link, let action {
                Button(action: action) {
                    HStack(spacing: 6) {
                        Text(link).font(FoundryType.body(13, weight: .semibold))
                        Image(systemName: "arrow.up.right").font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(FoundryInk.orange)
                    .frame(minHeight: 44)
                }
                .buttonStyle(.plain)
            }
        }
        .accessibilityAddTraits(.isHeader)
    }
}

struct FoundryIntroHeading: View {
    let label: String
    let title: String
    var detail: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            FoundryEyebrow(title: label)
            Text(title)
                .font(FoundryType.display(51))
                .foregroundStyle(FoundryInk.paper)
                .accessibilityAddTraits(.isHeader)
            if let detail {
                Text(detail)
                    .font(FoundryType.body(15))
                    .foregroundStyle(FoundryInk.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct FoundryPill: View {
    let title: String
    var selected = false
    var symbol: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let symbol { Image(systemName: symbol).font(.system(size: 12, weight: .medium)) }
                Text(title).font(FoundryType.body(13, weight: .semibold)).fixedSize()
            }
            .padding(.horizontal, 13)
            .frame(minHeight: 40)
            .foregroundStyle(selected ? FoundryInk.darkText : FoundryInk.muted)
            .background(selected ? FoundryInk.gold : FoundryInk.surface, in: Capsule())
            .overlay(Capsule().strokeBorder(selected ? .clear : FoundryInk.stroke, lineWidth: 1))
        }
        .buttonStyle(FoundryPressBehavior())
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

struct FoundrySheetTop: View {
    let title: String
    var caption: String?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(FoundryType.display(38)).accessibilityAddTraits(.isHeader)
                if let caption {
                    Text(caption).font(FoundryType.body(13)).foregroundStyle(FoundryInk.muted)
                }
            }
            Spacer()
            FoundryRoundButton(symbol: "xmark", label: "Close") { dismiss() }
        }
        .padding(.horizontal, 20)
        .padding(.top, 21)
        .padding(.bottom, 12)
    }
}

struct FoundryEmptyView: View {
    let symbol: String
    let title: String
    let detail: String

    var body: some View {
        VStack(spacing: 9) {
            Image(systemName: symbol).font(.system(size: 29, weight: .thin)).foregroundStyle(FoundryInk.orange)
            Text(title).font(FoundryType.display(31)).foregroundStyle(FoundryInk.paper)
            Text(detail).font(FoundryType.body(14)).foregroundStyle(FoundryInk.muted).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(22)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 20))
        .overlay(RoundedRectangle(cornerRadius: 20).strokeBorder(FoundryInk.stroke, lineWidth: 1))
    }
}

struct FoundryField: View {
    let title: String
    let symbol: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: symbol).foregroundStyle(FoundryInk.orange)
            TextField(title, text: $text)
                .font(FoundryType.body(15))
                .keyboardType(keyboard)
                .tint(FoundryInk.orange)
        }
        .frame(minHeight: 49)
        .padding(.horizontal, 14)
        .background(FoundryInk.surface, in: RoundedRectangle(cornerRadius: 13))
        .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(FoundryInk.stroke, lineWidth: 1))
    }
}

struct FoundryAtmosphere: View {
    var body: some View {
        FoundryInk.background
            .overlay(alignment: .topTrailing) {
                RadialGradient(colors: [FoundryInk.tint.opacity(0.37), .clear], center: .topTrailing, startRadius: 7, endRadius: 320)
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)
    }
}
