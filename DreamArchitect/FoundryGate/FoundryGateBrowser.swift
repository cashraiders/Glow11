import SwiftUI
import UIKit
@preconcurrency import WebKit

@MainActor
struct EmbeddedBrowsePane: UIViewRepresentable {
    let url: String
    let onUnavailable: () -> Void
    private let userAgent = makeBrowseUserAgent()

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsAirPlayForMediaPlayback = true
        configuration.allowsPictureInPictureMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.customUserAgent = userAgent
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.showsHorizontalScrollIndicator = false

        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(
            context.coordinator,
            action: #selector(EmbeddedBrowsePilot.performPullToRefresh(_:)),
            for: .valueChanged
        )
        refreshControl.tintColor = .black
        webView.scrollView.refreshControl = refreshControl
        context.coordinator.prepare(webView)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    func makeCoordinator() -> EmbeddedBrowsePilot {
        EmbeddedBrowsePilot(self)
    }

    static func dismantleUIView(_ webView: WKWebView, coordinator: EmbeddedBrowsePilot) {
        coordinator.cancel()
        webView.navigationDelegate = nil
        webView.stopLoading()
    }
}

@MainActor
final class EmbeddedBrowsePilot: NSObject, WKNavigationDelegate {
    private static let networkRules = """
    [
      {"trigger":{"url-filter":"^[a-z][a-z0-9+.-]*://"},"action":{"type":"block"}},
      {"trigger":{"url-filter":"^https://"},"action":{"type":"ignore-previous-rules"}},
      {"trigger":{"url-filter":"^wss://"},"action":{"type":"ignore-previous-rules"}}
    ]
    """

    private let pane: EmbeddedBrowsePane
    private var preparation: Task<Void, Never>?
    private var policyInstalled = false
    private var hasLoadedPage = false
    private var isInactive = false

    init(_ pane: EmbeddedBrowsePane) {
        self.pane = pane
    }

    func prepare(_ webView: WKWebView) {
        preparation = Task { [weak self, weak webView] in
            guard let source = self?.pane.url,
                  let url = URL(string: source),
                  GameDataHTTP.isHTTPSURL(url),
                  let store = WKContentRuleListStore.default() else {
                self?.reportUnavailable()
                return
            }
            do {
                let ruleList = try await store.compileContentRuleList(
                    forIdentifier: "DreamArchitect.FoundryGate.HTTPSOnly.v1",
                    encodedContentRuleList: Self.networkRules
                )
                guard !Task.isCancelled, let self, !self.isInactive, let webView else { return }
                guard let ruleList else {
                    self.reportUnavailable()
                    return
                }
                webView.configuration.userContentController.add(ruleList)
                self.policyInstalled = true
                webView.load(URLRequest(url: url))
            } catch {
                if !Task.isCancelled { self?.reportUnavailable() }
            }
        }
    }

    func cancel() {
        isInactive = true
        preparation?.cancel()
    }

    @objc func performPullToRefresh(_ sender: UIRefreshControl) {
        if policyInstalled, !isInactive, let webView = sender.firstSuperviewMatching(WKWebView.self) {
            webView.reload()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            sender.endRefreshing()
        }
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping @MainActor (WKNavigationActionPolicy) -> Void
    ) {
        guard policyInstalled, !isInactive, let url = navigationAction.request.url, GameDataHTTP.isHTTPSURL(url) else {
            decisionHandler(.cancel)
            if navigationAction.targetFrame?.isMainFrame == true { reportUnavailable() }
            return
        }
        if navigationAction.targetFrame?.isMainFrame == true {
            DraftSessionVault.lastBrowseURL = pane.url
        }
        decisionHandler(.allow)
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationResponse: WKNavigationResponse,
        decisionHandler: @escaping @MainActor (WKNavigationResponsePolicy) -> Void
    ) {
        guard policyInstalled, !isInactive, let url = navigationResponse.response.url, GameDataHTTP.isHTTPSURL(url) else {
            decisionHandler(.cancel)
            if navigationResponse.isForMainFrame { reportUnavailable() }
            return
        }
        decisionHandler(.allow)
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        hasLoadedPage = true
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: any Error) {
        if (error as? URLError)?.code != .cancelled { reportUnavailable() }
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: any Error) {
        if (error as? URLError)?.code != .cancelled { reportUnavailable() }
    }

    private func reportUnavailable() {
        guard !isInactive, !hasLoadedPage else { return }
        isInactive = true
        pane.onUnavailable()
    }
}

@MainActor
private func makeBrowseUserAgent() -> String {
    let device = UIDevice.current
    let osVersion = device.systemVersion.replacingOccurrences(of: ".", with: "_")
    return """
    Mozilla/5.0 (\(device.model); CPU \(device.model) OS \(osVersion) like Mac OS X) \
    AppleWebKit/605.1.15 (KHTML, like Gecko) Version/\(device.systemVersion) Mobile/15E148 Safari/604.1
    """
}
