import Foundation

@testable import BoilerplateApp

extension Person {
    static let empty: Person = .init(
        name: "Luke",
        height: "",
        mass: "",
        hairColor: "",
        skinColor: "",
        eyeColor: "",
        birthYear: "",
        gender: "",
        homeworld: nil,
        films: [],
        species: [],
        vehicles: [],
        starships: [],
        created: "",
        edited: "",
        url: URL(string: "https://www.google.com/")!
    )
}
