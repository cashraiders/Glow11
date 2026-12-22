import Foundation
import Observation

enum FoundryLinkStatus: Equatable {
    case local
    case connecting
    case live
    case offline

    var label: String {
        switch self {
        case .local: "On-device studio"
        case .connecting: "Connecting to studio"
        case .live: "Live studio connected"
        case .offline: "Studio offline"
        }
    }

    var detail: String {
        switch self {
        case .local: "Daily briefs and seeds are generated on this iPhone."
        case .connecting: "Opening a secure connection for daily briefs and seeds."
        case .live: "Daily briefs and seeds are available from the studio server."
        case .offline: "Daily briefs and seeds are available on this iPhone."
        }
    }

    var isLive: Bool { self == .live }
}

struct FoundryDailyBrief: Codable, Equatable, Sendable {
    let day: String
    let seed: UInt32
    let title: String
    let prompt: String
}

@MainActor
final class FoundryGateway: Observable {
    private let observationRegistrar = ObservationRegistrar()
    private var currentStatus: FoundryLinkStatus
    private var maintenanceID: UUID?
    private let wire: FoundryStudioWire?

    private(set) var status: FoundryLinkStatus {
        get {
            observationRegistrar.access(self, keyPath: \.status)
            return currentStatus
        }
        set {
            guard currentStatus != newValue else { return }
            observationRegistrar.withMutation(of: self, keyPath: \.status) {
                currentStatus = newValue
            }
        }
    }

    nonisolated static var shippedEndpoint: URL? {
        if let configured = Bundle.main.object(forInfoDictionaryKey: "DreamStudioEndpoint") as? String,
           let endpoint = secureEndpoint(from: configured) {
            return endpoint
        }
        guard let resource = Bundle.main.url(forResource: "StudioEndpoint", withExtension: "txt"),
              let configured = try? String(contentsOf: resource, encoding: .utf8) else { return nil }
        return secureEndpoint(from: configured)
    }

    init(endpoint: URL? = FoundryGateway.shippedEndpoint) {
        wire = endpoint.map(FoundryStudioWire.init(endpoint:))
        currentStatus = endpoint == nil ? .local : .offline
    }

    func prepare() async {
        guard wire != nil else { return }
        _ = await contact(.hello)
    }

    func maintainConnection() async {
        guard let wire else { return }
        let id = UUID()
        maintenanceID = id
        defer {
            if maintenanceID == id {
                maintenanceID = nil
                wire.disconnect()
                status = .offline
            }
        }
        var retrySeconds = 4
        while !Task.isCancelled, maintenanceID == id {
            await prepare()
            let delay = status.isLive ? 25 : retrySeconds
            retrySeconds = status.isLive ? 4 : min(retrySeconds * 2, 32)
            do {
                try await Task.sleep(for: .seconds(delay))
            } catch {
                break
            }
        }
    }

    func dailyChallenge() async -> FoundryDailyBrief {
        let fallback = Self.localDailyChallenge()
        guard let brief = await contact(.daily)?.brief else { return fallback }
        return brief
    }

    func randomSeed() async -> UInt32 {
        await contact(.seed)?.seed ?? UInt32.random(in: .min ... .max)
    }

    static func localDailyChallenge(at date: Date = .now) -> FoundryDailyBrief {
        let format = Date.ISO8601FormatStyle(timeZone: .gmt).year().month().day().dateSeparator(.dash)
        let day = date.formatted(format)
        let seed = "dreamarchitect/daily/\(day)".utf8.reduce(UInt32(2_166_136_261)) {
            ($0 ^ UInt32($1)) &* 16_777_619
        }
        let brief = studioBriefs[Int(seed % UInt32(studioBriefs.count))]
        return FoundryDailyBrief(day: day, seed: seed, title: brief.0, prompt: brief.1)
    }

    private static let studioBriefs = [
        ("Amber Atrium", "Compose a room around a single warm pool of light."),
        ("After the Rain", "Use a reflective surface and leave a path open to the window."),
        ("Concrete & Canopy", "Set an organic silhouette against a strong geometric wall."),
        ("The Quiet Wing", "Keep a broad open center and furnish its edges."),
        ("Desert Refuge", "Make a small seating area feel sheltered inside a large room."),
        ("Night Gallery", "Arrange objects so shadows become part of the exhibition."),
        ("A Room for Fog", "Create a long sightline with a single focal point at its end."),
        ("Two Temperatures", "Place cool and warm materials on either side of the same view."),
        ("Soft Brutalism", "Combine an imposing shell with a tight cluster of soft furniture."),
        ("Winter Solarium", "Orient a gathering space toward the brightest wall."),
        ("A Place to Pause", "Frame a seat with two objects of different heights."),
        ("Pocket Courtyard", "Create a clearing by concentrating large objects around the perimeter.")
    ]

    private nonisolated static func secureEndpoint(from value: String) -> URL? {
        guard var parts = URLComponents(string: value.trimmingCharacters(in: .whitespacesAndNewlines)),
              let host = parts.host, !host.isEmpty,
              parts.user == nil, parts.password == nil, parts.query == nil, parts.fragment == nil,
              parts.scheme?.lowercased() == "wss" || parts.scheme?.lowercased() == "https" else { return nil }
        parts.scheme = "wss"
        if parts.path.isEmpty || parts.path == "/" { parts.path = "/v1/studio" }
        return parts.url
    }

    private func contact(_ action: FoundryStudioAction) async -> FoundryStudioReply? {
        guard let wire, !Task.isCancelled else { return nil }
        if status != .live { status = .connecting }
        let reply = await wire.send(action)
        guard !Task.isCancelled else { return nil }
        status = reply == nil ? .offline : .live
        return reply
    }
}

private enum FoundryStudioAction: String, Codable {
    case hello
    case daily
    case seed
}

private struct FoundryStudioRequest: Encodable {
    let type: FoundryStudioAction
    let id: UUID
    let version = 1
}

private struct FoundryStudioReply: Decodable {
    let type: FoundryStudioAction
    let id: UUID
    let version: Int
    let service: String?
    let seed: UInt32?
    let brief: FoundryDailyBrief?

    func matches(_ action: FoundryStudioAction) -> Bool {
        guard version == 1, type == action else { return false }
        switch action {
        case .hello: return service == "dream-architect-studio"
        case .daily:
            guard let brief else { return false }
            return !brief.title.isEmpty && !brief.prompt.isEmpty && brief.day.count == 10
        case .seed: return seed != nil
        }
    }
}

@MainActor
private final class FoundryStudioWire {
    private struct Waiter {
        let action: FoundryStudioAction
        let continuation: CheckedContinuation<FoundryStudioReply?, Never>
        let deadline: Task<Void, Never>
    }

    private let endpoint: URL
    private let session: URLSession
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    private var socket: URLSessionWebSocketTask?
    private var receiver: Task<Void, Never>?
    private var waiters: [UUID: Waiter] = [:]
    private var reconnectAfter = ContinuousClock.now

    init(endpoint: URL) {
        self.endpoint = endpoint
        let configuration = URLSessionConfiguration.ephemeral
        configuration.timeoutIntervalForRequest = 4
        configuration.timeoutIntervalForResource = 300
        configuration.urlCache = nil
        session = URLSession(configuration: configuration)
    }

    deinit {
        receiver?.cancel()
        session.invalidateAndCancel()
    }

    func send(_ action: FoundryStudioAction) async -> FoundryStudioReply? {
        guard !Task.isCancelled, ContinuousClock.now >= reconnectAfter else { return nil }
        let id = UUID()
        guard let bytes = try? encoder.encode(FoundryStudioRequest(type: action, id: id)),
              let text = String(data: bytes, encoding: .utf8) else { return nil }
        let activeSocket = connect()

        return await withTaskCancellationHandler {
            await withCheckedContinuation { continuation in
                guard !Task.isCancelled else {
                    continuation.resume(returning: nil)
                    return
                }
                let deadline = Task { [weak self, weak activeSocket] in
                    do {
                        try await Task.sleep(for: .milliseconds(2_200))
                    } catch {
                        return
                    }
                    guard let self, let activeSocket, self.waiters[id] != nil else { return }
                    self.fail(activeSocket)
                }
                waiters[id] = Waiter(action: action, continuation: continuation, deadline: deadline)
                Task { [weak self, weak activeSocket] in
                    guard let activeSocket else { return }
                    do {
                        try await activeSocket.send(.string(text))
                    } catch {
                        self?.fail(activeSocket)
                    }
                }
            }
        } onCancel: {
            Task { @MainActor [weak self] in self?.finish(id, reply: nil) }
        }
    }

    func disconnect() {
        receiver?.cancel()
        receiver = nil
        socket?.cancel(with: .goingAway, reason: nil)
        socket = nil
        for id in Array(waiters.keys) { finish(id, reply: nil) }
    }

    private func connect() -> URLSessionWebSocketTask {
        if let socket { return socket }
        let activeSocket = session.webSocketTask(with: endpoint)
        activeSocket.maximumMessageSize = 4_096
        socket = activeSocket
        activeSocket.resume()
        receiver = Task { [weak self, weak activeSocket] in
            guard let activeSocket else { return }
            while !Task.isCancelled {
                do {
                    let message = try await activeSocket.receive()
                    guard let self else {
                        activeSocket.cancel(with: .goingAway, reason: nil)
                        return
                    }
                    self.accept(message, from: activeSocket)
                } catch {
                    guard !Task.isCancelled else { return }
                    self?.fail(activeSocket)
                    return
                }
            }
        }
        return activeSocket
    }

    private func accept(_ message: URLSessionWebSocketTask.Message, from activeSocket: URLSessionWebSocketTask) {
        guard socket === activeSocket,
              case .string(let text) = message,
              let reply = try? decoder.decode(FoundryStudioReply.self, from: Data(text.utf8)),
              let waiter = waiters[reply.id], reply.matches(waiter.action) else { return }
        finish(reply.id, reply: reply)
    }

    private func finish(_ id: UUID, reply: FoundryStudioReply?) {
        guard let waiter = waiters.removeValue(forKey: id) else { return }
        waiter.deadline.cancel()
        waiter.continuation.resume(returning: reply)
    }

    private func fail(_ activeSocket: URLSessionWebSocketTask) {
        guard socket === activeSocket else { return }
        reconnectAfter = ContinuousClock.now.advanced(by: .seconds(2))
        disconnect()
    }
}
