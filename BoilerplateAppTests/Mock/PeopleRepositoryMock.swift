import Foundation
@testable import BoilerplateApp

final class PeopleRepositoryMock: PeopleRepository {
    private let errorToThrow: Error?
    private let peopleResponseToReturn: PeopleResponse

    var getPeopleCalled = false
    var getPeopleNextPageCalled = false
    var nextPagePassed: URL?

    init(
        getPeopleCalled: Bool = false,
        getPeopleNextPageCalled: Bool = false,
        nextPagePassed: URL? = nil,
        errorToThrow: Error? = nil,
        peopleResponseToReturn: PeopleResponse = .mock
    ) {
        self.getPeopleCalled = getPeopleCalled
        self.getPeopleNextPageCalled = getPeopleNextPageCalled
        self.nextPagePassed = nextPagePassed
        self.errorToThrow = errorToThrow
        self.peopleResponseToReturn = peopleResponseToReturn
    }

    func getPeople() async throws -> PeopleResponse {
        getPeopleCalled = true

        if let errorToThrow { throw errorToThrow }
        return peopleResponseToReturn
    }

    func getPeopleNextPage(_ url: URL?) async throws -> PeopleResponse {
        getPeopleNextPageCalled = true
        nextPagePassed = url

        if let errorToThrow { throw errorToThrow }
        return peopleResponseToReturn
    }
}
