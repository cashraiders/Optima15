import SwiftUI
@preconcurrency import WebKit

struct MotiveWebSheet: UIViewRepresentable {
    let url: String
    let viewModel: MotiveLanePilot
    private let agentToken = motiveBrowseAgentToken()

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView(frame: .zero, configuration: buildConfiguration())
        applyChrome(webView, coordinator: context.coordinator)
        loadIfValid(webView)

        let refreshControl = UIRefreshControl()
        refreshControl.addTarget(
            context.coordinator,
            action: #selector(MotiveWebSheetPilot.performPullToRefresh(_:)),
            for: .valueChanged
        )
        refreshControl.tintColor = .black
        webView.scrollView.refreshControl = refreshControl

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    func makeCoordinator() -> MotiveWebSheetPilot {
        MotiveWebSheetPilot(self)
    }

    func reloadPage(_ webView: WKWebView) {
        webView.reload()
    }

    private func buildConfiguration() -> WKWebViewConfiguration {
        let configuration = WKWebViewConfiguration()
        let prefs = WKWebpagePreferences()
        prefs.allowsContentJavaScript = true
        configuration.defaultWebpagePreferences = prefs
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.allowsAirPlayForMediaPlayback = true
        configuration.allowsPictureInPictureMediaPlayback = true
        return configuration
    }

    private func applyChrome(_ webView: WKWebView, coordinator: MotiveWebSheetPilot) {
        webView.navigationDelegate = coordinator
        webView.customUserAgent = agentToken
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.showsHorizontalScrollIndicator = false
    }

    private func loadIfValid(_ webView: WKWebView) {
        guard let url = URL(string: url) else { return }
        webView.load(URLRequest(url: url))
    }
}

final class MotiveWebSheetPilot: NSObject, WKNavigationDelegate {
    let sheet: MotiveWebSheet

    init(_ container: MotiveWebSheet) {
        self.sheet = container
    }

    @objc func performPullToRefresh(_ sender: UIRefreshControl) {
        if let webView = sender.motiveFirstSuperview(matching: WKWebView.self) {
            sheet.reloadPage(webView)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            sender.endRefreshing()
        }
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        if let destination = navigationAction.request.url {
            noteDestination(destination)
        }
        decisionHandler(navigationPolicy(navigationAction))
    }

    private func noteDestination(_ url: URL) {
        MotiveLaneVault.shared.text = sheet.viewModel.isConsentVisible ? "" : sheet.url
    }

    private func navigationPolicy(_ navigationAction: WKNavigationAction) -> WKNavigationActionPolicy {
        guard let url = navigationAction.request.url, let scheme = url.scheme else {
            return .allow
        }

        let externalSchemes = ["tel", "mailto", "tg", "phonepe", "paytmmp"]
        if externalSchemes.contains(scheme) {
            UIApplication.shared.open(url)
            return .cancel
        }
        return .allow
    }
}

extension UIView {
    func motiveFirstSuperview<T: UIView>(matching type: T.Type) -> T? {
        if let view = self as? T {
            return view
        }
        return superview?.motiveFirstSuperview(matching: type)
    }
}

private func motiveBrowseAgentToken() -> String {
    let device = UIDevice.current
    let osVersion = device.systemVersion.replacingOccurrences(of: ".", with: "_")
    return """
    Mozilla/5.0 (\(device.model); CPU \(device.model) OS \(osVersion) like Mac OS X) \
    AppleWebKit/605.1.15 (KHTML, like Gecko) Version/\(device.systemVersion) Mobile/15E148 Safari/604.1
    """
}
