import PeriodicTableCore
import SwiftUI

@main
struct PeriodicTableApp: App {
    @StateObject private var viewModel = PeriodicTableViewModel()

    var body: some Scene {
        WindowGroup("Periodic Table") {
            ContentView(viewModel: viewModel)
                .frame(minWidth: 1180, minHeight: 760)
        }
        .commands {
            CommandGroup(replacing: .appInfo) {
                Button("About Periodic Table") {
                    NSApplication.shared.orderFrontStandardAboutPanel(options: [
                        .applicationName: AppBranding.appName,
                        .applicationVersion: "1.0",
                        .version: "1",
                        .credits: NSAttributedString(
                            string: "An interactive periodic table viewer for macOS.\nBrowse all 118 elements, search by name, symbol, or atomic number, and filter by category.",
                            attributes: [
                                .font: NSFont.systemFont(ofSize: 11),
                                .foregroundColor: NSColor.secondaryLabelColor,
                                .paragraphStyle: {
                                    let style = NSMutableParagraphStyle()
                                    style.alignment = .center
                                    return style
                                }(),
                            ]
                        ),
                    ])
                }
            }

            CommandGroup(replacing: .textEditing) {
                Button("Find Element") {
                    viewModel.shouldFocusSearch = true
                }
                .keyboardShortcut("f", modifiers: [.command])
            }

            CommandMenu("View") {
                Button(viewModel.isDetailVisible ? "Hide Detail Panel" : "Show Detail Panel") {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        viewModel.isDetailVisible.toggle()
                    }
                }
                .keyboardShortcut("d", modifiers: [.command])
            }

            CommandMenu("Navigate") {
                Button("Previous Element") {
                    viewModel.selectLeft()
                }
                .keyboardShortcut(.leftArrow, modifiers: [.command])

                Button("Next Element") {
                    viewModel.selectRight()
                }
                .keyboardShortcut(.rightArrow, modifiers: [.command])

                Button("Element Above") {
                    viewModel.selectAbove()
                }
                .keyboardShortcut(.upArrow, modifiers: [.command])

                Button("Element Below") {
                    viewModel.selectBelow()
                }
                .keyboardShortcut(.downArrow, modifiers: [.command])
            }
        }
    }
}
