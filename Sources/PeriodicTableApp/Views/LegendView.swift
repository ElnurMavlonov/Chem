import PeriodicTableCore
import SwiftUI

struct LegendView: View {
    let elements: [Element]

    private var uniqueCategories: [ElementCategory] {
        elements
            .map(\.category)
            .reduce(into: [ElementCategory]()) { result, cat in
                if !result.contains(cat) { result.append(cat) }
            }
            .sorted { $0.displayName < $1.displayName }
    }

    var body: some View {
        FlowLayout(spacing: 6) {
            ForEach(uniqueCategories, id: \.self) { cat in
                HStack(spacing: 4) {
                    Image(systemName: cat.symbolName)
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(cat.color)

                    RoundedRectangle(cornerRadius: 3)
                        .fill(cat.color)
                        .frame(width: 10, height: 10)

                    Text(cat.displayName)
                        .font(.system(size: 10))
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
