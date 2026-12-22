import Combine
import Foundation
import Network

@MainActor
final class DraftRoutePilot: ObservableObject {
    @Published private(set) var activeSurface: DraftSurfacePhase = .bootHold

    private let pathMonitor = NWPathMonitor()
    private let pathQueue = DispatchQueue(label: "DraftRoutePilot.NetworkPath")
    private let http = GameDataHTTP()
    private let configuration: DraftGateConfiguration
    private let startupTimeout: TimeInterval = 12
    private var isNetworkUnavailable = false
    private var isResolving = false

    init(configuration: DraftGateConfiguration) {
        self.configuration = configuration
        pathMonitor.pathUpdateHandler = { [weak self] path in
            let isUnavailable = path.status == .unsatisfied
            Task { @MainActor [weak self] in
                self?.updateNetworkAvailability(isUnavailable)
            }
        }
        pathMonitor.start(queue: pathQueue)
    }

    func resolveRemoteFlowSurface() async {
        guard activeSurface == .bootHold, !isResolving else { return }
        isResolving = true
        defer { isResolving = false }
        let destination = await fetchConfiguredRemoteBrowseURL(timeout: startupTimeout)
        guard !Task.isCancelled, activeSurface == .bootHold else { return }

        if let destination, !isNetworkUnavailable {
            activeSurface = .remoteBrowse(destination)
        } else {
            activeSurface = .nativeLab
        }
        DraftSessionVault.isFirstLaunch = false
    }

    func returnToNative() {
        if case .remoteBrowse = activeSurface { activeSurface = .nativeLab }
    }

    private func fetchConfiguredRemoteBrowseURL(timeout: TimeInterval) async -> URL? {
        guard let endpoints = configuration.configEndpoints else { return nil }

        do {
            let configData: Data
            do {
                configData = try await http.get(endpoints.primary, timeout: timeout)
            } catch DraftGateHTTPError.notFound {
                configData = try await http.get(endpoints.versioned, timeout: timeout)
            }
            let configURL = try JSONDecoder().decode(URLConfig.self, from: configData).url
            let data = try await http.get(configURL, timeout: timeout)
            let destination = try JSONDecoder().decode(URLConfig.self, from: data).url
            let response = try await http.getResponse(destination, timeout: timeout)
            let final = response.url
            print(final)
            guard final != configuration.privacyPolicyURL else { return nil }
            return final
        } catch {
            return nil
        }
    }

    private func updateNetworkAvailability(_ isUnavailable: Bool) {
        isNetworkUnavailable = isUnavailable
        if isUnavailable { returnToNative() }
    }

    deinit {
        pathMonitor.cancel()
    }
}
