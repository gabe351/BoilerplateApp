import SwiftUI

@main
struct BoilerplateAppApp: App {
    var body: some Scene {
        WindowGroup {
            MainView(
                viewModel: MainViewModel(
                    getPeopleUseCase: GetPeopleUseCaseImpl(
                        repository: PeopleRepositoryImpl()
                    )
                )
            )
        }
    }
}
