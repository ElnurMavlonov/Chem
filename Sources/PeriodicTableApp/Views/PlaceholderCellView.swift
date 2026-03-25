import SwiftUI

struct PlaceholderCellView: View {
    let label: String

    var body: some View {
        RoundedRectangle(cornerRadius: 7)
            .fill(Color.secondary.opacity(0.12))
            .overlay(
                RoundedRectangle(cornerRadius: 7)
                    .stroke(Color.secondary.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [4]))
            )
            .overlay(
                Text(label)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(.secondary)
            )
    }
}
