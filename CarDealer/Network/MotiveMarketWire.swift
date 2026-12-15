import Combine
import Foundation

struct MotiveMarketPulse: Codable, Equatable, Sendable {
    let type: String
    let version: Int
    let edition: Int
    let budget: Int
    let sport: Int
    let collector: Int

    static func edition(at date: Date) -> Int {
        Int(date.timeIntervalSince1970 / 900)
    }

    static func forecast(at date: Date) -> Self {
        let edition = edition(at: date)
        let days = max(0, edition / 96)
        let sessions = [(3, 0, 1), (0, 3, 1), (1, 0, 3), (2, 1, 0), (0, 2, 1)]
        let (budget, sport, collector) = sessions[days % sessions.count]
        return Self(type: "market", version: 1, edition: edition, budget: budget, sport: sport, collector: collector)
    }

    func isCurrent(at date: Date) -> Bool {
        guard type == "market", version == 1, [budget, sport, collector].allSatisfy((-12...12).contains) else {
            return false
        }
        let expected = Self.edition(at: date)
        return (expected - 1...expected + 1).contains(edition)
    }

    var headline: String {
        if budget >= max(sport, collector) { return "Budget cars lead buyer demand." }
        if sport >= collector { return "Sports buyers are paying a premium." }
        return "Collectors are bidding up rare stock."
    }
}

enum MotiveWireDestination {
    static let production = URL(string: "wss://car.cardealersimulatorgame.com/api/market")!

    static func destinations(in bundle: Bundle = .main) -> [URL] {
        let configured = configuredDestination(in: bundle)
        #if targetEnvironment(simulator) && DEBUG
        if configured == nil {
            return [URL(string: "ws://localhost:41783/api/market")!, production]
        }
        #endif
        return [configured ?? production]
    }

    private static func configuredDestination(in bundle: Bundle) -> URL? {
        guard let file = bundle.url(forResource: "MotiveHost", withExtension: "plist"),
              let data = try? Data(contentsOf: file),
              let settings = try? PropertyListDecoder().decode([String: String].self, from: data),
              let raw = settings["SocketURL"], let url = URL(string: raw),
              url.scheme == "wss", url.host != nil, url.user == nil, url.password == nil,
              url.path == "/api/market", url.query == nil, url.fragment == nil else { return nil }
        return url
    }
}

@MainActor
final class MotiveMarketWire: ObservableObject {
    @Published private(set) var status = "Offline forecast"
    @Published private(set) var headline = MotiveMarketPulse.forecast(at: Date()).headline
    private let destinations: [URL]
    private let defaults: UserDefaults
    private let cacheKey = "lotline.market.edition.v1"
    private var generation = UUID()
    private var lastDelivered: MotiveMarketPulse?

    init(destinations: [URL]? = nil, defaults: UserDefaults = .standard) {
        self.destinations = destinations ?? MotiveWireDestination.destinations()
        self.defaults = defaults
    }

    func run(_ onPulse: @escaping @MainActor (MotiveMarketPulse) -> Void) async {
        let current = UUID()
        generation = current
        lastDelivered = nil
        deliverForecast(onPulse)
        let session = makeSession()
        defer { session.invalidateAndCancel() }
        var reconnectDelay = 2
        while isRunning(current) {
            for url in destinations {
                guard isRunning(current) else { return }
                let received = await stream(url, session: session, generation: current, onPulse: onPulse)
                if received { reconnectDelay = 2 }
            }
            guard isRunning(current) else { return }
            deliverForecast(onPulse)
            do { try await Task.sleep(for: .seconds(reconnectDelay)) } catch { return }
            reconnectDelay = min(reconnectDelay * 2, 45)
        }
    }

    private func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.timeoutIntervalForRequest = 10
        configuration.httpShouldSetCookies = false
        configuration.httpCookieStorage = nil
        configuration.urlCredentialStorage = nil
        configuration.urlCache = nil
        return URLSession(configuration: configuration)
    }

    private func isRunning(_ identifier: UUID) -> Bool {
        !Task.isCancelled && generation == identifier
    }

    private func stream(
        _ url: URL, session: URLSession, generation current: UUID,
        onPulse: @escaping @MainActor (MotiveMarketPulse) -> Void
    ) async -> Bool {
        let socket = session.webSocketTask(with: url)
        socket.maximumMessageSize = 1024
        socket.resume()
        var lastFrame = Date()
        var received = false
        let watchdog = Task { @MainActor in
            while !Task.isCancelled {
                do { try await Task.sleep(for: .seconds(10)) } catch { return }
                if Date().timeIntervalSince(lastFrame) > 55 {
                    socket.cancel(with: .goingAway, reason: nil)
                    return
                }
            }
        }
        defer {
            watchdog.cancel()
            socket.cancel(with: .goingAway, reason: nil)
        }
        do {
            try await withTaskCancellationHandler {
                try await socket.send(.string(#"{"type":"subscribe","version":1}"#))
                while isRunning(current) {
                    let frame = try await socket.receive()
                    guard isRunning(current) else { break }
                    guard let pulse = decoded(frame), pulse.isCurrent(at: Date()) else { break }
                    lastFrame = Date()
                    received = true
                    if status != "Live market" || lastDelivered != pulse {
                        if let data = try? JSONEncoder().encode(pulse) { defaults.set(data, forKey: cacheKey) }
                        deliver(pulse, status: "Live market", to: onPulse)
                    }
                }
            } onCancel: {
                socket.cancel(with: .goingAway, reason: nil)
            }
        } catch { return received }
        return received
    }

    private func decoded(_ frame: URLSessionWebSocketTask.Message) -> MotiveMarketPulse? {
        let data: Data
        switch frame {
        case .string(let text): data = Data(text.utf8)
        case .data(let bytes): data = bytes
        @unknown default: return nil
        }
        return try? JSONDecoder().decode(MotiveMarketPulse.self, from: data)
    }

    private func deliverForecast(_ onPulse: @MainActor (MotiveMarketPulse) -> Void) {
        let now = Date()
        if let data = defaults.data(forKey: cacheKey),
           let cached = try? JSONDecoder().decode(MotiveMarketPulse.self, from: data),
           cached.isCurrent(at: now), cached.edition == MotiveMarketPulse.edition(at: now) {
            deliver(cached, status: "Cached market", to: onPulse)
        } else {
            deliver(.forecast(at: now), status: "Offline forecast", to: onPulse)
        }
    }

    private func deliver(_ pulse: MotiveMarketPulse, status newStatus: String, to onPulse: @MainActor (MotiveMarketPulse) -> Void) {
        if status != newStatus { status = newStatus }
        if headline != pulse.headline { headline = pulse.headline }
        if pulse != lastDelivered {
            lastDelivered = pulse
            onPulse(pulse)
        }
    }
}
