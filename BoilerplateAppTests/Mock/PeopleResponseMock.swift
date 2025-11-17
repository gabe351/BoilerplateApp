import Foundation
@testable import BoilerplateApp

extension PeopleResponse {
    static let mock: PeopleResponse = .init(
        count: 1,
        next: nil,
        previous: nil,
        results: [.empty]
    )
}
