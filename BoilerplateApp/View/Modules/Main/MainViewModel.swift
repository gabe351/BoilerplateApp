import Foundation
import Combine

@MainActor
final class MainViewModel: ObservableObject {
    @Published var people: [Person] = []
    @Published var isLoading = false
    @Published var hasMorePages = true
    @Published var state: ViewState = .loading
    
    private var nextPageURL: URL? = nil
    private let getPeopleUseCase: GetPeopleUseCase

    init(getPeopleUseCase: GetPeopleUseCase) {
        self.getPeopleUseCase = getPeopleUseCase

        Task {
            await fetchPeople()
        }
    }

    func loadMorePeopleIfNeeded(currentPerson: Person) {
        guard let nextPageURL else { return }
        let thresholdIndex = people.index(people.endIndex, offsetBy: -5)
        if people.firstIndex(where: { $0.name == currentPerson.name }) == thresholdIndex {
            Task {
                do {
                    let peopleResponse = try await getPeopleUseCase.execute(nextPage: nextPageURL)
                    self.nextPageURL = peopleResponse.next
                    self.people.append(contentsOf: peopleResponse.results ?? [])
                } catch {
                    print("Fail to fetch next page")
                }
            }
        }
    }

    func fetchPeople() async {
        setState(.loading)
        do {
            let peopleResponse = try await getPeopleUseCase.execute()
            self.nextPageURL = peopleResponse.next
            self.people = peopleResponse.results ?? []
            setState(.loaded)
        } catch {
            print("Handle error")
        }
    }

    func setState(_ state: ViewState) {
        self.state = state
    }

    enum ViewState {
        case loading
        case loaded
    }
}
