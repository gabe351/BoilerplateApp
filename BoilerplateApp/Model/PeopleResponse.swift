import Foundation

struct PeopleResponse: Codable {
    let count: Int
    let next: URL?
    let previous: URL?
    let results: [Person]?
}
