import SwiftUI
import UIKit

struct FoundryNativeSearchField: UIViewRepresentable {
    let prompt: String
    let identifier: String
    @Binding var text: String

    func makeCoordinator() -> FoundryNativeSearchRelay {
        FoundryNativeSearchRelay(text: $text)
    }

    func makeUIView(context: Context) -> UISearchTextField {
        let field = UISearchTextField()
        field.overrideUserInterfaceStyle = .dark
        field.borderStyle = .none
        field.backgroundColor = UIColor(FoundryInk.surface)
        field.layer.cornerRadius = 13
        field.layer.borderWidth = 1
        field.layer.borderColor = UIColor(FoundryInk.stroke).cgColor
        field.textColor = UIColor(FoundryInk.paper)
        field.tintColor = UIColor(FoundryInk.orange)
        field.attributedPlaceholder = NSAttributedString(
            string: prompt,
            attributes: [.foregroundColor: UIColor(FoundryInk.muted)]
        )
        let typeface = UIFont(name: "DMSans-9ptRegular", size: 15) ?? .systemFont(ofSize: 15)
        field.font = UIFontMetrics(forTextStyle: .body).scaledFont(for: typeface, compatibleWith: field.traitCollection)
        field.adjustsFontForContentSizeCategory = true
        field.clearButtonMode = .always
        field.returnKeyType = .search
        field.autocapitalizationType = .none
        field.autocorrectionType = .no
        field.spellCheckingType = .no
        field.accessibilityLabel = prompt
        field.accessibilityIdentifier = identifier
        field.text = text
        field.delegate = context.coordinator
        field.addTarget(context.coordinator, action: #selector(FoundryNativeSearchRelay.editingChanged(_:)), for: .editingChanged)
        return field
    }

    func updateUIView(_ field: UISearchTextField, context: Context) {
        context.coordinator.text = $text
        if field.markedTextRange == nil, field.text != text {
            field.text = text
        }
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView field: UISearchTextField, context: Context) -> CGSize? {
        guard let width = proposal.width, width.isFinite else { return nil }
        return CGSize(width: width, height: max(49, (field.font?.lineHeight ?? 18) + 22))
    }
}

@MainActor
final class FoundryNativeSearchRelay: NSObject, UITextFieldDelegate {
    var text: Binding<String>

    init(text: Binding<String>) {
        self.text = text
    }

    @objc func editingChanged(_ field: UITextField) {
        guard field.markedTextRange == nil else { return }
        let query = field.text ?? ""
        if text.wrappedValue != query { text.wrappedValue = query }
    }

    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        text.wrappedValue = ""
        return true
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        editingChanged(textField)
        textField.resignFirstResponder()
        return true
    }
}
