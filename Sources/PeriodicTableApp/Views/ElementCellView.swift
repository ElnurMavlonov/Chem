import PeriodicTableCore
import SwiftUI

struct ElementCellView: View {
    let element: Element
    let isSelected: Bool
    let isMatching: Bool
    let action: () -> Void

    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 1) {
                Text(String(element.atomicNumber))
                    .font(.system(size: 9))
                    .foregroundStyle(.white.opacity(0.7))

                Text(element.symbol)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(1)

                Text(element.name)
                    .font(.system(size: 8))
                    .foregroundStyle(.white.opacity(0.8))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)

                Spacer(minLength: 0)

                HStack {
                    Spacer(minLength: 0)
                    Image(systemName: element.category.symbolName)
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(element.category.symbolTint.opacity(0.95))
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(4)
            .background(
                RoundedRectangle(cornerRadius: 7)
                    .fill(element.category.color.opacity(isMatching ? 1.0 : 0.35))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 7)
                    .fill(isHovered ? Color.white.opacity(0.12) : Color.clear)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 7)
                    .stroke(
                        isSelected ? Color.white : Color.white.opacity(0.15),
                        lineWidth: isSelected ? 2.5 : 0.5
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: 7))
            .scaleEffect(isHovered ? 1.05 : 1.0)
            .animation(.easeOut(duration: 0.15), value: isHovered)
        }
        .buttonStyle(.plain)
        .opacity(isMatching ? 1 : 0.55)
        .onHover { isHovered = $0 }
        .accessibilityLabel("\(element.name), atomic number \(element.atomicNumber), \(element.category.displayName)")
        .accessibilityHint("Click to view details")
    }
}
