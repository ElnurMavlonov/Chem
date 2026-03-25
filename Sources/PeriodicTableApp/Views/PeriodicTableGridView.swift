import PeriodicTableCore
import SwiftUI

struct PeriodicTableGridView: View {
    @ObservedObject var viewModel: PeriodicTableViewModel

    private let cellSize: CGFloat = 62
    private let cellSpacing: CGFloat = 2
    private let labelWidth: CGFloat = 24

    private var maxColumn: Int {
        viewModel.elements.map(\.xpos).max() ?? 18
    }

    private var maxRow: Int {
        viewModel.elements.map(\.ypos).max() ?? 10
    }

    var body: some View {
        VStack(alignment: .leading, spacing: cellSpacing) {
            HStack(spacing: cellSpacing) {
                Color.clear.frame(width: labelWidth, height: 16)
                ForEach(1...maxColumn, id: \.self) { col in
                    Text("\(col)")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .frame(width: cellSize, height: 16)
                }
            }
            ForEach(1...maxRow, id: \.self) { row in
                HStack(spacing: cellSpacing) {
                    Text(periodLabel(for: row))
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .frame(width: labelWidth, height: cellSize)
                    ForEach(1...maxColumn, id: \.self) { column in
                        cell(atRow: row, column: column)
                    }
                }
            }
        }
    }

    private func periodLabel(for row: Int) -> String {
        switch row {
        case 1...7: return "\(row)"
        case 9: return "6"
        case 10: return "7"
        default: return ""
        }
    }

    @ViewBuilder
    private func cell(atRow row: Int, column: Int) -> some View {
        let location = GridLocation(x: column, y: row)

        if let element = viewModel.elementLookup[location] {
            ElementCellView(
                element: element,
                isSelected: element.id == viewModel.selectedElement?.id,
                isMatching: viewModel.isMatching(element),
                action: {
                    viewModel.select(element)
                }
            )
            .frame(width: cellSize, height: cellSize)
        } else if row == 6 && column == 3 {
            PlaceholderCellView(label: "57-71")
                .frame(width: cellSize, height: cellSize)
        } else if row == 7 && column == 3 {
            PlaceholderCellView(label: "89-103")
                .frame(width: cellSize, height: cellSize)
        } else {
            Color.clear
                .frame(width: cellSize, height: cellSize)
        }
    }
}
