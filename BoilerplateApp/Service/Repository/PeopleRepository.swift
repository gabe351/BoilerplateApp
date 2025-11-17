import Foundation

final class PeopleRepositoryImpl: PeopleRepository {
    private let networkManager: NetworkManaging
    init(networkManager: NetworkManaging = NetworkManager()) {
        self.networkManager = networkManager
    }

    func getPeople() async throws -> PeopleResponse {
        return try await networkManager.request(.people)
    }

    func getPeopleNextPage(_ nextUrl: URL?) async throws -> PeopleResponse {
        return try await networkManager.request(requestURL: nextUrl, .none)
    }
}
