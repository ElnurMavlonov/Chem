import SwiftUI

public enum ElementCategory: String, Codable, CaseIterable, Hashable {
    case diatomicNonmetal = "diatomic nonmetal"
    case nobleGas = "noble gas"
    case alkaliMetal = "alkali metal"
    case alkalineEarthMetal = "alkaline earth metal"
    case metalloid = "metalloid"
    case polyatomicNonmetal = "polyatomic nonmetal"
    case postTransitionMetal = "post-transition metal"
    case transitionMetal = "transition metal"
    case lanthanide = "lanthanide"
    case actinide = "actinide"
    case unknownTransitionMetal = "unknown, probably transition metal"
    case unknownPostTransitionMetal = "unknown, probably post-transition metal"
    case unknownMetalloid = "unknown, probably metalloid"
    case unknownNobleGas = "unknown, predicted to be noble gas"

    public var displayName: String {
        rawValue
            .split(separator: " ")
            .map { token in
                guard let first = token.first else { return "" }
                return String(first).uppercased() + token.dropFirst().lowercased()
            }
            .joined(separator: " ")
    }

    public var color: Color {
        switch self {
        case .diatomicNonmetal:
            Color(red: 0.40, green: 0.75, blue: 0.95)
        case .polyatomicNonmetal:
            Color(red: 0.45, green: 0.65, blue: 0.90)
        case .alkaliMetal:
            Color(red: 0.95, green: 0.50, blue: 0.45)
        case .alkalineEarthMetal:
            Color(red: 0.95, green: 0.70, blue: 0.35)
        case .postTransitionMetal, .unknownPostTransitionMetal:
            Color(red: 0.55, green: 0.82, blue: 0.65)
        case .transitionMetal, .unknownTransitionMetal:
            Color(red: 0.95, green: 0.82, blue: 0.40)
        case .metalloid, .unknownMetalloid:
            Color(red: 0.45, green: 0.80, blue: 0.75)
        case .lanthanide:
            Color(red: 0.90, green: 0.60, blue: 0.75)
        case .actinide:
            Color(red: 0.82, green: 0.55, blue: 0.85)
        case .nobleGas, .unknownNobleGas:
            Color(red: 0.60, green: 0.60, blue: 0.95)
        }
    }
}
