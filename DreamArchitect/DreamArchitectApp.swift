import Foundation
import SwiftUI

@main
struct DreamArchitectApp: App {
    init() {
        FoundryType.register()
    }

    var body: some Scene {
        WindowGroup {
            DraftGateShell(
                loader: FoundrySplashView().foregroundStyle(FoundryInk.paper),
                backendURL: gateOrigin,
                privacyPolicyURL: FoundryStudioSettings.privacyURL
            ) {
                FoundryStudioRoot()
            }
            .preferredColorScheme(.dark)
            .tint(FoundryInk.orange)
        }
    }

    private var gateOrigin: URL? {
        guard let endpoint = FoundryGateway.shippedEndpoint,
              var origin = URLComponents(url: endpoint, resolvingAgainstBaseURL: false) else { return nil }
        origin.scheme = "https"
        origin.path = ""
        return origin.url
    }
}
