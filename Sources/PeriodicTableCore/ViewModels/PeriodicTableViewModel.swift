import Combine
import SwiftUI

@MainActor
public final class PeriodicTableViewModel: ObservableObject {
    public static let allCategoriesLabel = "All Categories"

    @Published public private(set) var elements: [Element] = []
    @Published public var searchText = ""
    @Published public var selectedCategory = allCategoriesLabel
    @Published public var selectedElement: Element?
    @Published public private(set) var loadError: String?

    @Published public private(set) var matchingElementIDs: Set<Int> = []
    @Published public private(set) var categories: [String] = []
    @Published public var shouldFocusSearch = false
    @Published public var isDetailVisible = true
    public private(set) var elementLookup: [GridLocation: Element] = [:]

    private let repository: ElementRepository
    private var cancellables = Set<AnyCancellable>()

    public init(repository: ElementRepository = ElementRepository()) {
        self.repository = repository
        loadElements()

        $searchText
            .combineLatest($selectedCategory)
            .sink { [weak self] _, _ in
                self?.recompute()
            }
            .store(in: &cancellables)
    }

    public func isMatching(_ element: Element) -> Bool {
        matchingElementIDs.contains(element.id)
    }

    public func select(_ element: Element) {
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedElement = element
        }
    }

    public func clearFilters() {
        searchText = ""
        selectedCategory = Self.allCategoriesLabel
    }

    // MARK: - Keyboard Navigation

    public func selectAbove() {
        guard let current = selectedElement else { return }
        let loc = GridLocation(x: current.xpos, y: current.ypos - 1)
        if let target = elementLookup[loc] { select(target) }
    }

    public func selectBelow() {
        guard let current = selectedElement else { return }
        let loc = GridLocation(x: current.xpos, y: current.ypos + 1)
        if let target = elementLookup[loc] { select(target) }
    }

    public func selectLeft() {
        guard let current = selectedElement else { return }
        let loc = GridLocation(x: current.xpos - 1, y: current.ypos)
        if let target = elementLookup[loc] { select(target) }
    }

    public func selectRight() {
        guard let current = selectedElement else { return }
        let loc = GridLocation(x: current.xpos + 1, y: current.ypos)
        if let target = elementLookup[loc] { select(target) }
    }

    // MARK: - Private

    private func loadElements() {
        do {
            let loadedElements = try repository.loadElements()
            elements = loadedElements
            elementLookup = Dictionary(uniqueKeysWithValues: loadedElements.map { element in
                (GridLocation(x: element.xpos, y: element.ypos), element)
            })
            selectedElement = loadedElements.first
            loadError = nil
            recompute()
            buildCategories()
        } catch {
            loadError = error.localizedDescription
        }
    }

    private func recompute() {
        let normalizedSearch = searchText
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        let searchAsNumber = Int(normalizedSearch)

        let filtered = elements.filter { element in
            let matchesCategory = selectedCategory == Self.allCategoriesLabel ||
                element.category.displayName == selectedCategory

            let matchesSearch: Bool
            if normalizedSearch.isEmpty {
                matchesSearch = true
            } else if let searchAsNumber {
                matchesSearch = element.atomicNumber == searchAsNumber
            } else {
                matchesSearch = element.name.lowercased().contains(normalizedSearch) ||
                    element.symbol.lowercased().contains(normalizedSearch)
            }

            return matchesCategory && matchesSearch
        }

        withAnimation(.easeInOut(duration: 0.2)) {
            matchingElementIDs = Set(filtered.map(\.id))
        }
    }

    private func buildCategories() {
        let categorySet = Set(elements.map(\.category.displayName))
        categories = [Self.allCategoriesLabel] + categorySet.sorted()
    }
}
