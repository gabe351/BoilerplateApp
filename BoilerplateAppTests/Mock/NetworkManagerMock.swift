import Foundation

@testable import BoilerplateApp

final class NetworkManagerMock: NetworkManaging {
    private let responseToReturn: Any?
    private let errorToThrow: NetworkError?
    var path: EndpointPath?
    var requestCalled = false
    
    init(
        responseToReturn: Any? = nil,
        errorToThrow: NetworkError? = nil
    ) {
        self.responseToReturn = responseToReturn
        self.errorToThrow = errorToThrow
    }

    func request<T>(
        requestURL baseURL: URL?,
        _ path: EndpointPath,
        method: HTTPMethod,
        body: (any Encodable)?,
        headers: [String: String]?
    ) async throws -> T where T: Decodable {
        requestCalled = true
        self.path = path
        if let errorToThrow { throw errorToThrow }
        guard let response = responseToReturn as? T else {
            throw TestError.decodeError
        }
        return response
    }
}
