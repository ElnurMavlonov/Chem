// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "PeriodicTableApp",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .executable(name: "PeriodicTableApp", targets: ["PeriodicTableApp"]),
    ],
    targets: [
        .target(
            name: "PeriodicTableCore",
            resources: [
                .process("Resources"),
            ]
        ),
        .executableTarget(
            name: "PeriodicTableApp",
            dependencies: ["PeriodicTableCore"],
            resources: [
                .process("Resources"),
            ]
        ),
        .testTarget(
            name: "PeriodicTableAppTests",
            dependencies: ["PeriodicTableCore"]
        ),
    ]
)
