import XCTest
@testable import PeriodicTableCore

@MainActor
final class ViewModelTests: XCTestCase {
    func testLoadsAllElements() {
        let vm = PeriodicTableViewModel()
        XCTAssertEqual(vm.elements.count, 118)
        XCTAssertNil(vm.loadError)
    }

    func testAllMatchByDefault() {
        let vm = PeriodicTableViewModel()
        XCTAssertEqual(vm.matchingElementIDs.count, 118)
    }

    func testSearchByName() {
        let vm = PeriodicTableViewModel()
        vm.searchText = "hydro"
        XCTAssertTrue(vm.matchingElementIDs.contains(1))
        XCTAssertEqual(vm.matchingElementIDs.count, 1)
    }

    func testSearchBySymbol() {
        let vm = PeriodicTableViewModel()
        vm.searchText = "He"
        XCTAssertTrue(vm.matchingElementIDs.contains(2))
    }

    func testSearchByAtomicNumber() {
        let vm = PeriodicTableViewModel()
        vm.searchText = "79"
        XCTAssertEqual(vm.matchingElementIDs.count, 1)
        XCTAssertTrue(vm.matchingElementIDs.contains(79))
    }

    func testCategoryFilter() {
        let vm = PeriodicTableViewModel()
        vm.selectedCategory = "Noble Gas"
        XCTAssertEqual(vm.matchingElementIDs.count, 7)
    }

    func testClearFilters() {
        let vm = PeriodicTableViewModel()
        vm.searchText = "hydrogen"
        vm.selectedCategory = "Noble Gas"
        vm.clearFilters()
        XCTAssertTrue(vm.searchText.isEmpty)
        XCTAssertEqual(vm.selectedCategory, PeriodicTableViewModel.allCategoriesLabel)
    }

    func testCategoriesListStartsWithAll() {
        let vm = PeriodicTableViewModel()
        XCTAssertEqual(vm.categories.first, PeriodicTableViewModel.allCategoriesLabel)
        XCTAssertGreaterThan(vm.categories.count, 1)
    }

    func testElementLookup() {
        let vm = PeriodicTableViewModel()
        let hydrogen = vm.elementLookup[GridLocation(x: 1, y: 1)]
        XCTAssertEqual(hydrogen?.name, "Hydrogen")
    }

    func testSelectElement() {
        let vm = PeriodicTableViewModel()
        let helium = vm.elements.first { $0.symbol == "He" }!
        vm.select(helium)
        XCTAssertEqual(vm.selectedElement?.symbol, "He")
    }
}
