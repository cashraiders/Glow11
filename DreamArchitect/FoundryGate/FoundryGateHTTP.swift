import Dispatch
import Foundation

enum DraftGateHTTPError: Error {
    case notFound
    case rateLimited
    case badResponse
}

nonisolated struct GameDataHTTP: Sendable {
    struct Response: Sendable {
        let body: Data
        let url: URL
    }

    func get(_ url: URL, timeout: TimeInterval = 16) async throws -> Data {
        try await getResponse(url, timeout: timeout).body
    }

    @concurrent
    func getResponse(_ url: URL, timeout: TimeInterval = 16) async throws -> Response {
        let deadline = DispatchTime.now() + timeout
        var current = url
        var visited = Set<URL>()

        for _ in 0..<8 {
            try Task.checkCancellation()
            guard visited.insert(current).inserted else { throw URLError(.httpTooManyRedirects) }
            guard let endpoint = Endpoint(current) else { throw URLError(.unsupportedURL) }
            let response = try await NetworkHTTPConnection.execute(
                host: endpoint.host,
                port: endpoint.port,
                request: endpoint.request,
                deadline: deadline
            )
            try Task.checkCancellation()

            switch response.statusCode {
            case 301, 302, 303, 307, 308:
                current = try Self.redirectDestination(response.headers["location"], relativeTo: current)
            case 200..<300:
                if response.statusCode == 204 || response.statusCode == 205 {
                    return Response(body: Data(), url: current)
                }
                let body = try HTTPContentDecoder.decode(response.body, encoding: response.headers["content-encoding"])
                return Response(body: body, url: current)
            case 404:
                throw DraftGateHTTPError.notFound
            case 429:
                throw DraftGateHTTPError.rateLimited
            default:
                throw DraftGateHTTPError.badResponse
            }
        }
        throw URLError(.httpTooManyRedirects)
    }

    static func isHTTPSURL(_ url: URL) -> Bool { Endpoint(url) != nil }

    private static func redirectDestination(_ location: String?, relativeTo current: URL) throws -> URL {
        guard let location, !location.isEmpty, let next = URL(string: location, relativeTo: current)?.absoluteURL else {
            throw DraftGateHTTPError.badResponse
        }
        guard isHTTPSURL(next) else { throw URLError(.unsupportedURL) }
        return next
    }

    private struct Endpoint {
        let host: String
        let port: UInt16
        let request: Data

        init?(_ url: URL) {
            guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
                  components.scheme?.lowercased() == "https" || components.scheme?.lowercased() == "http",
                  let encodedHost = components.encodedHost, !encodedHost.isEmpty,
                  components.user == nil, components.password == nil,
                  components.rangeOfPort == nil || components.port != nil else { return nil }
            host = encodedHost.trimmingCharacters(in: CharacterSet(charactersIn: "[]"))
            guard let port = UInt16(exactly: components.port ?? 443), port != 0 else { return nil }
            self.port = port

            var authority = host.contains(":") ? "[\(host)]" : host
            if let explicitPort = components.port { authority += ":\(explicitPort)" }
            var target = components.percentEncodedPath.isEmpty ? "/" : components.percentEncodedPath
            if let query = components.percentEncodedQuery { target += "?\(query)" }

            request = Data([
                "GET \(target) HTTP/1.1",
                "Host: \(authority)",
                "User-Agent: EsportsDraftLab/1.0 (iOS study app)",
                "Accept: */*",
                "Accept-Encoding: gzip, deflate",
                "Connection: close",
                "", ""
            ].joined(separator: "\r\n").utf8)
        }
    }
}
