import Foundation

protocol NetworkConfigurable {
    var baseURL: URL? { get }
}

struct DefaultNetworkConfiguration: NetworkConfigurable {
    static let shared = DefaultNetworkConfiguration()

    let baseURL: URL?

    private init() {
        self.baseURL = URL(string: "https://swapi.dev/api/")
    }
}
