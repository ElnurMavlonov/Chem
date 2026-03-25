import PeriodicTableCore
import SwiftUI

enum AppBranding {
    static let appName = "Periodic Atlas"
    static let appSubtitle = "Explore all 118 elements"
}

extension ElementCategory {
    var symbolName: String {
        switch self {
        case .diatomicNonmetal:
            return "aqi.low"
        case .polyatomicNonmetal:
            return "circle.grid.hex"
        case .nobleGas, .unknownNobleGas:
            return "sparkles"
        case .alkaliMetal:
            return "flame"
        case .alkalineEarthMetal:
            return "mountain.2"
        case .metalloid, .unknownMetalloid:
            return "triangle"
        case .postTransitionMetal, .unknownPostTransitionMetal:
            return "hammer"
        case .transitionMetal, .unknownTransitionMetal:
            return "gearshape.2"
        case .lanthanide:
            return "sun.max"
        case .actinide:
            return "burst"
        }
    }

    var symbolTint: Color {
        switch self {
        case .nobleGas, .unknownNobleGas:
            return .white
        case .alkaliMetal:
            return Color(red: 1.0, green: 0.94, blue: 0.86)
        case .lanthanide:
            return Color(red: 1.0, green: 0.93, blue: 0.97)
        case .actinide:
            return Color(red: 0.98, green: 0.92, blue: 1.0)
        default:
            return .white.opacity(0.92)
        }
    }
}

struct AppLogoView: View {
    var size: CGFloat = 54

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.26, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.08, green: 0.18, blue: 0.33),
                            Color(red: 0.08, green: 0.48, blue: 0.62),
                            Color(red: 0.20, green: 0.69, blue: 0.64),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            Circle()
                .stroke(Color.white.opacity(0.34), lineWidth: size * 0.06)
                .padding(size * 0.17)

            Ellipse()
                .stroke(Color.white.opacity(0.22), lineWidth: size * 0.035)
                .rotationEffect(.degrees(25))
                .padding(size * 0.14)

            Text("PT")
                .font(.system(size: size * 0.36, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.18), radius: 10, y: 6)
        .accessibilityHidden(true)
    }
}
