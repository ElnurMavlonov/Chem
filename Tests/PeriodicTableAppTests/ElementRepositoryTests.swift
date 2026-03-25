import XCTest
@testable import PeriodicTableCore

final class ElementRepositoryTests: XCTestCase {
    func testLoadsAndDecodesElements() throws {
        let repo = ElementRepository()
        let elements = try repo.loadElements()
        XCTAssertEqual(elements.count, 118)
        XCTAssertEqual(elements.first?.atomicNumber, 1)
        XCTAssertEqual(elements.last?.atomicNumber, 118)
    }

    func testElementsSortedByAtomicNumber() throws {
        let repo = ElementRepository()
        let elements = try repo.loadElements()
        for i in 1..<elements.count {
            XCTAssertLessThan(elements[i - 1].atomicNumber, elements[i].atomicNumber)
        }
    }

    func testAllElementsHaveValidGridPositions() throws {
        let repo = ElementRepository()
        let elements = try repo.loadElements()
        for element in elements {
            XCTAssertGreaterThanOrEqual(element.xpos, 1)
            XCTAssertLessThanOrEqual(element.xpos, 18)
            XCTAssertGreaterThanOrEqual(element.ypos, 1)
            XCTAssertLessThanOrEqual(element.ypos, 10)
        }
    }
}
