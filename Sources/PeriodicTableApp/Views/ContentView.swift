import PeriodicTableCore
import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: PeriodicTableViewModel
    @FocusState private var isSearchFocused: Bool

    var body: some View {
        HSplitView {
            VStack(alignment: .leading, spacing: 10) {
                titleBlock
                    .fixedSize(horizontal: false, vertical: true)

                controls
                    .fixedSize(horizontal: false, vertical: true)

                if let loadError = viewModel.loadError {
                    Text(loadError)
                        .foregroundStyle(.red)
                        .font(.callout)
                }

                LegendView(elements: viewModel.elements)
                    .fixedSize(horizontal: false, vertical: true)

                ScrollView([.horizontal, .vertical]) {
                    PeriodicTableGridView(viewModel: viewModel)
                        .padding(8)
                }
                .background(Color(nsColor: .controlBackgroundColor).opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.primary.opacity(0.1), lineWidth: 1)
                )

                Text("Showing \(viewModel.matchingElementIDs.count) of \(viewModel.elements.count) elements")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding()

            if viewModel.isDetailVisible {
                Divider()

                ElementDetailView(element: viewModel.selectedElement)
                    .frame(minWidth: 300, idealWidth: 340, maxWidth: 380)
                    .padding()
            }
        }
        .background(KeyboardNavigationView(viewModel: viewModel, focusSearch: { isSearchFocused = true }))
        .onChange(of: viewModel.shouldFocusSearch) { newValue in
            if newValue {
                isSearchFocused = true
                viewModel.shouldFocusSearch = false
            }
        }
    }

    private var titleBlock: some View {
        HStack(alignment: .center, spacing: 12) {
            AppLogoView(size: 42)

            VStack(alignment: .leading, spacing: 2) {
                Text(AppBranding.appName)
                    .font(.title3.weight(.bold))

                Text(AppBranding.appSubtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 0)
        }
    }

    private var controls: some View {
        HStack(alignment: .bottom, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Search")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                TextField("Name, symbol, or atomic number", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .frame(minWidth: 320)
                    .focused($isSearchFocused)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("Category")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Picker("Category", selection: $viewModel.selectedCategory) {
                    ForEach(viewModel.categories, id: \.self) { category in
                        Text(category).tag(category)
                    }
                }
                .pickerStyle(.menu)
                .frame(width: 260)
            }

            Button("Clear") {
                viewModel.clearFilters()
            }
            .keyboardShortcut("k", modifiers: [.command, .shift])

            Spacer()
        }
    }
}

// MARK: - Keyboard Navigation (macOS 13 compatible)

private struct KeyboardNavigationView: NSViewRepresentable {
    let viewModel: PeriodicTableViewModel
    let focusSearch: () -> Void

    func makeNSView(context: Context) -> NSView {
        let view = KeyCaptureView()
        let focusSearch = focusSearch
        view.onKeyDown = { [weak viewModel] event in
            guard let viewModel else { return false }
            switch event.keyCode {
            case 126: // Up
                viewModel.selectAbove()
                return true
            case 125: // Down
                viewModel.selectBelow()
                return true
            case 123: // Left
                viewModel.selectLeft()
                return true
            case 124: // Right
                viewModel.selectRight()
                return true
            case 3 where event.modifierFlags.contains(.command): // Cmd+F
                DispatchQueue.main.async { focusSearch() }
                return true
            default:
                return false
            }
        }
        DispatchQueue.main.async {
            view.window?.makeFirstResponder(view)
        }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {}
}

private class KeyCaptureView: NSView {
    var onKeyDown: ((NSEvent) -> Bool)?

    override var acceptsFirstResponder: Bool { true }

    override func keyDown(with event: NSEvent) {
        if onKeyDown?(event) != true {
            super.keyDown(with: event)
        }
    }
}
