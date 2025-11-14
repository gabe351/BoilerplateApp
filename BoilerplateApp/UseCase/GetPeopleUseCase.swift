import Foundation

protocol PeopleRepository {
    func getPeople() async throws -> PeopleResponse
    func getPeopleNextPage(_ nextUrl: URL?) async throws -> PeopleResponse
}

protocol GetPeopleUseCase {
    func execute() async throws -> PeopleResponse
    func execute(nextPage: URL?) async throws -> PeopleResponse
}

struct GetPeopleUseCaseImpl: GetPeopleUseCase {
    private let repository: PeopleRepository

    init(repository: PeopleRepository) {
        self.repository = repository
    }

    func execute() async throws -> PeopleResponse {
        try await repository.getPeople()
    }

    func execute(nextPage: URL?) async throws -> PeopleResponse {
        try await repository.getPeopleNextPage(nextPage)
    }
}
