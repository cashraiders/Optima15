import SwiftUI
import Network
import Foundation
import Combine

@MainActor
final class MotiveLanePilot: ObservableObject {
    @Published var activeSurface: MotiveLanePhase = .warmupLane
    @Published var relayAxisURLString: String?
    @Published var isConsentVisible = false

    private let pathMonitor = NWPathMonitor()
    private let pathQueue = DispatchQueue(label: "MotiveLanePilot.NetworkPath")
    private var didResolveRemote = false

    init() {
        observeNetworkPath()
        beginSurfaceResolution()
    }

    private func beginSurfaceResolution() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            guard let self, !self.didResolveRemote else { return }
            self.activeSurface = .deskFloor
        }
        Task { await resolveRemoteSurface() }
    }

    private func resolveRemoteSurface() async {
        if let url = await fetchConfiguredBrowseURL() {
            didResolveRemote = true
            relayAxisURLString = url.absoluteString
            activeSurface = .browseLane
        } else {
            activeSurface = .deskFloor
        }
    }

    private func observeNetworkPath() {
        pathMonitor.pathUpdateHandler = { [weak self] path in
            guard path.status == .unsatisfied else { return }
            DispatchQueue.main.async {
                self?.activeSurface = .deskFloor
            }
        }
        pathMonitor.start(queue: pathQueue)
    }

    func fetchConfiguredBrowseURL() async -> URL? {
        do {
            guard let configURL = URL(string: MotiveLaneGlyphs.remoteManifestAddress) else {
                fallBackToDeskFloor()
                return nil
            }

            var request = URLRequest(url: configURL)
            request.timeoutInterval = TimeInterval.random(in: 9...12)

            let (data, _) = try await URLSession.shared.data(for: request)

            guard
                let json = try? JSONSerialization.jsonObject(with: data) as? [String: String],
                let urlString = json["url"],
                let url = URL(string: urlString)
            else {
                fallBackToDeskFloor()
                return nil
            }

            let probeRequest = URLRequest(url: url)
            let (_, response) = try await URLSession.shared.data(for: probeRequest)
            if let finalURL = response.url,
               finalURL.absoluteString == MotiveLaneGlyphs.privacyPolicyURL {
                fallBackToDeskFloor()
                return nil
            }

            return url
        } catch {
            fallBackToDeskFloor()
            return nil
        }
    }

    private func fallBackToDeskFloor() {
        activeSurface = .deskFloor
    }

    deinit {
        pathMonitor.cancel()
    }
}
