import SwiftUI

struct MainView: View {
    @StateObject var viewModel: MainViewModel

    init(viewModel: @escaping @autoclosure () -> MainViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel())
    }

    var body: some View {
        switch viewModel.state {
        case .loading:
            loadingView
        case .loaded:
            contentView
        }
    }
    
    var contentView: some View {
        VStack {
            Text("List of people from the api")
                .font(.title)
                .padding(.bottom)
            List(viewModel.people) { person in
                Text(person.name)
                    .onAppear {
                        viewModel.loadMorePeopleIfNeeded(currentPerson: person)
                    }
            }
        }
    }
    
    var loadingView: some View {
        VStack {
            ProgressView()
            Text("Loading")
        }
    }
}

#if DEBUG
private final class DummyGetPeopleUseCase: GetPeopleUseCase {
    func execute() async throws -> PeopleResponse {
        PeopleResponse(
            count: 0,
            next: nil,
            previous: nil,
            results: []
        )
    }

    func execute(nextPage: URL?) async throws -> PeopleResponse {
        PeopleResponse(
            count: 0,
            next: nil,
            previous: nil,
            results: []
        )
    }
}
#endif

#Preview {
    MainView(
        viewModel: MainViewModel(
            getPeopleUseCase: DummyGetPeopleUseCase()
        )
    )
}
