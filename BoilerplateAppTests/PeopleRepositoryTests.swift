import Testing
import Foundation
@testable import BoilerplateApp

@Suite("Repository tests")
struct RepositoryImplTests {
    @Test
    func getPeople_callsNetworkManager() async throws {
        let mock = NetworkManagerMock(responseToReturn: PeopleResponse.mock)
        let repo = await PeopleRepositoryImpl(networkManager: mock)
        
        let _ = try await repo.getPeople()
        
        #expect(mock.requestCalled == true)
        #expect(mock.path == .people)
    }
    
    @Test
    func getPeopleNextPage_callsNetworkManager() async throws {
        let mock = NetworkManagerMock(responseToReturn: PeopleResponse.mock)
        let repo = await PeopleRepositoryImpl(networkManager: mock)
        
        let _ = try await repo.getPeopleNextPage(nil)
        
        #expect(mock.requestCalled == true)
        #expect(mock.path == EndpointPath.none)
    }
    
    @Test
    func repository_propagatesErrorOnGetPeople() async throws {
        let mock = NetworkManagerMock(errorToThrow: .requestFailed(999))
        let repo = await PeopleRepositoryImpl(networkManager: mock)

        do {
            _ = try await repo.getPeople()
            Issue.record("Expected an error but got none")
        } catch {
            #expect(error is NetworkError)
        }
        
        #expect(mock.requestCalled == true)
    }
    
    @Test
    func repository_propagatesErrorOnGetPeopleNextPage() async throws {
        let mock = NetworkManagerMock(errorToThrow: .requestFailed(999))
        let repo = await PeopleRepositoryImpl(networkManager: mock)

        do {
            _ = try await repo.getPeopleNextPage(nil)
            Issue.record("Expected an error but got none")
        } catch {
            #expect(error is NetworkError)
        }
        
        #expect(mock.requestCalled == true)
    }
}
