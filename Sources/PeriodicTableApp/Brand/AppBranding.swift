import PeriodicTableCore
import SwiftUI

enum AppBranding {
    static let appName = "Periodic Atlas"
    static let appSubtitle = "Explore all 118 elements"
    static let appMonogram = "PA"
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
            RoundedRectangle(cornerRadius: size * 0.24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.07, green: 0.16, blue: 0.30),
                            Color(red: 0.04, green: 0.43, blue: 0.58),
                            Color(red: 0.10, green: 0.70, blue: 0.62),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            RoundedRectangle(cornerRadius: size * 0.24, style: .continuous)
                .strokeBorder(Color.white.opacity(0.16), lineWidth: size * 0.035)

            Ellipse()
                .stroke(Color.white.opacity(0.36), lineWidth: size * 0.06)
                .rotationEffect(.degrees(-18))
                .padding(size * 0.12)

            Ellipse()
                .stroke(Color.white.opacity(0.20), lineWidth: size * 0.045)
                .rotationEffect(.degrees(30))
                .padding(size * 0.16)

            Circle()
                .fill(Color.white.opacity(0.85))
                .frame(width: size * 0.1, height: size * 0.1)
                .offset(x: size * 0.22, y: -size * 0.19)

            Text(AppBranding.appMonogram)
                .font(.system(size: size * 0.34, weight: .black, design: .rounded))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.22), radius: 12, y: 6)
        .accessibilityHidden(true)
    }
}
