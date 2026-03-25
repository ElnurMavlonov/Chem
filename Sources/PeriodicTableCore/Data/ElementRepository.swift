import Foundation

public struct ElementRepository {
    public enum RepositoryError: Error, LocalizedError {
        case resourceNotFound

        public var errorDescription: String? {
            "Could not find elements.json in the resource bundle."
        }
    }

    public init() {}

    public func loadElements() throws -> [Element] {
        guard let url = Bundle.module.url(forResource: "elements", withExtension: "json") else {
            throw RepositoryError.resourceNotFound
        }
        let data = try Data(contentsOf: url)
        let elements = try JSONDecoder().decode([Element].self, from: data)
        return elements.sorted { $0.atomicNumber < $1.atomicNumber }
    }
}
