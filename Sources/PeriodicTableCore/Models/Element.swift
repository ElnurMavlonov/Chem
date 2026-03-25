import Foundation

public struct Element: Codable, Identifiable, Hashable {
    public let atomicNumber: Int
    public let symbol: String
    public let name: String
    public let category: ElementCategory
    public let period: Int
    public let group: Int?
    public let xpos: Int
    public let ypos: Int
    public let atomicMass: Double?
    public let phase: String?
    public let electronConfiguration: String?
    public let summary: String?

    public var id: Int { atomicNumber }

    public var formattedAtomicMass: String {
        guard let atomicMass else {
            return "n/a"
        }

        if atomicMass >= 100 {
            return String(format: "%.3f", atomicMass)
        }

        return String(format: "%.4f", atomicMass)
    }

    public var formattedGroup: String {
        guard let group else {
            return "n/a"
        }

        return String(group)
    }
}
