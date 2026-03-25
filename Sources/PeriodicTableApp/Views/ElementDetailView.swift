import PeriodicTableCore
import SwiftUI

struct ElementDetailView: View {
    let element: Element?

    var body: some View {
        Group {
            if let element {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(spacing: 6) {
                            Text(String(element.atomicNumber))
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(.white.opacity(0.7))

                            Text(element.symbol)
                                .font(.system(size: 52, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)

                            Text(element.name)
                                .font(.title3.weight(.semibold))
                                .foregroundStyle(.white.opacity(0.9))

                            Text(element.formattedAtomicMass)
                                .font(.system(size: 13))
                                .foregroundStyle(.white.opacity(0.7))

                            Image(systemName: element.category.symbolName)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(element.category.symbolTint.opacity(0.95))
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(element.category.color)
                        )

                        VStack(alignment: .leading, spacing: 10) {
                            HStack(alignment: .center, spacing: 8) {
                                Text("Category")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .frame(width: 110, alignment: .leading)

                                Label(element.category.displayName, systemImage: element.category.symbolName)
                                    .font(.body)
                            }

                            infoRow(label: "Phase", value: element.phase ?? "n/a")

                            Divider()

                            infoRow(label: "Period", value: String(element.period))
                            infoRow(label: "Group", value: element.formattedGroup)
                            infoRow(label: "Atomic Mass", value: element.formattedAtomicMass)
                            infoRow(label: "Electron Config", value: element.electronConfiguration ?? "n/a")
                        }

                        if let summary = element.summary {
                            Divider()
                            Text(summary)
                                .font(.body)
                                .foregroundStyle(.secondary)
                                .lineSpacing(3)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } else {
                VStack(alignment: .center, spacing: 10) {
                    Image("DocumentIcon")
                        .resizable()
                        .interpolation(.high)
                        .frame(width: 56, height: 56)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    Text("Select an element")
                        .font(.title3.weight(.semibold))

                    Text("Choose any element tile to view details.")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    private func infoRow(label: String, value: String) -> some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .frame(width: 110, alignment: .leading)

            Text(value)
                .font(.body)
                .textSelection(.enabled)

            Spacer(minLength: 0)
        }
    }
}
