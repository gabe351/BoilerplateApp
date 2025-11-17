import Foundation

enum NetworkError: Error {
    case invalidURL
    case requestFailed(Int)
    case decodingFailed(Error)
    case unknown(Error)
}

protocol NetworkManaging {
    func request<T: Decodable>(
        requestURL baseURL: URL?,
        _ path: EndpointPath,
        method: HTTPMethod,
        body: Encodable?,
        headers: [String: String]?
    ) async throws -> T
}

extension NetworkManaging {
    func request<T: Decodable>(
        requestURL baseURL: URL? = URL(string: "https://swapi.dev/api/"),
        _ path: EndpointPath,
        method: HTTPMethod = .get,
        body: Encodable? = nil,
        headers: [String: String]? = nil
    ) async throws -> T {
        try await request(
            requestURL: baseURL,
            path,
            method: method,
            body: body,
            headers: headers
        )
    }
}

final class NetworkManager: NetworkManaging {
    func request<T: Decodable>(
        requestURL baseURL: URL? = URL(string: "https://swapi.dev/api/"),
        _ path: EndpointPath,
        method: HTTPMethod = .get,
        body: Encodable? = nil,
        headers: [String: String]? = nil
    ) async throws -> T {
        guard let requestUrl = baseURL else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: requestUrl.appendingPathComponent(path.rawValue))
        request.httpMethod = method.rawValue
        request.allHTTPHeaderFields = headers ?? ["Content-Type": "application/json"]
        
        if let body = body {
            request.httpBody = try JSONEncoder().encode(body)
        }

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.requestFailed(-1)
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.requestFailed(httpResponse.statusCode)
            }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                return decoded
            } catch {
                throw NetworkError.decodingFailed(error)
            }
        } catch {
            throw NetworkError.unknown(error)
        }
    }
}
