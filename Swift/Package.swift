// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "Nand2Tetris",
    platforms: [.macOS(.v27)],
    products: [
        .executable(name: "n2t", targets: ["Nand2Tetris"])
    ],
    dependencies: [
    ],
    targets: [
        .executableTarget(
            name: "Nand2Tetris",
            dependencies: [],
            swiftSettings: [
                .enableExperimentalFeature("LiteralExpressions")
            ]
        ),
        .testTarget(
            name: "Nand2TetrisTests",
            dependencies: ["Nand2Tetris"]
        )
    ]
)
