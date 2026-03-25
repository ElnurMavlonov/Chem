import XCTest
@testable import PeriodicTableCore

final class ElementCategoryTests: XCTestCase {
    func testDecodesAllCategories() throws {
        let jsonStrings = [
            "diatomic nonmetal", "noble gas", "alkali metal",
            "alkaline earth metal", "metalloid", "polyatomic nonmetal",
            "post-transition metal", "transition metal", "lanthanide",
            "actinide", "unknown, probably transition metal",
            "unknown, probably post-transition metal",
            "unknown, probably metalloid",
            "unknown, predicted to be noble gas",
        ]

        for string in jsonStrings {
            let json = "\"\(string)\""
            let data = json.data(using: .utf8)!
            let category = try JSONDecoder().decode(ElementCategory.self, from: data)
            XCTAssertEqual(category.rawValue, string)
        }
    }

    func testDisplayNameCapitalizesWords() {
        XCTAssertEqual(ElementCategory.diatomicNonmetal.displayName, "Diatomic Nonmetal")
        XCTAssertEqual(ElementCategory.nobleGas.displayName, "Noble Gas")
        XCTAssertEqual(ElementCategory.postTransitionMetal.displayName, "Post-transition Metal")
    }

    func testAllCategoriesHaveColors() {
        for category in ElementCategory.allCases {
            _ = category.color
        }
    }
}
