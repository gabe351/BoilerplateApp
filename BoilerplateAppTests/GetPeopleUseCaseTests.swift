import Testing
import Foundation
@testable import BoilerplateApp

@Suite("Get people use case tests")
struct GetPeopleUseCaseTests {
    @Test
    func execute_callsRepositoryGetPeople() async throws {
        let mock = PeopleRepositoryMock()
        let sut = await GetPeopleUseCaseImpl(repository: mock)

        _ = try await sut.execute()

        #expect(mock.getPeopleCalled == true)
        #expect(mock.getPeopleNextPageCalled == false)
    }

    @Test
    func execute_returnsRepositoryResponse() async throws {
        let givenReturn = PeopleResponse(
            count: 10,
            next: nil,
            previous: nil,
            results: []
        )
        let mock = PeopleRepositoryMock(peopleResponseToReturn: givenReturn)
        let sut = await GetPeopleUseCaseImpl(repository: mock)
        let result = try await sut.execute().count

        #expect(result == 10)
    }

    @Test
    func executeNextPage_callsRepositoryGetPeopleNextPage() async throws {
        let expectedURL = URL(string: "https://example.com/next")!
        let mock = PeopleRepositoryMock()
        let sut = await GetPeopleUseCaseImpl(repository: mock)

        _ = try await sut.execute(nextPage: expectedURL)

        #expect(mock.getPeopleNextPageCalled == true)
        #expect(mock.nextPagePassed == expectedURL)
    }

    @Test
    func execute_propagatesError() async {
        let mock = PeopleRepositoryMock(errorToThrow: TestError.executeError)
        let sut = await GetPeopleUseCaseImpl(repository: mock)
        do {
            _ = try await sut.execute()
            Issue.record("Expected an error but got none")
        } catch {
            #expect((error as? TestError) == .executeError)
        }
    }
    
    @Test
    func executeNextPage_propagatesError() async {
        let mock = PeopleRepositoryMock(errorToThrow: TestError.executeNextError)
        let sut = await GetPeopleUseCaseImpl(repository: mock)
        do {
            _ = try await sut.execute(nextPage: nil)
            Issue.record("Expected an error but got none")
        } catch {
            #expect((error as? TestError) == .executeNextError)
        }
    }
}
