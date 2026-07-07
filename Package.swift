// swift-tools-version: 6.2
import PackageDescription

// Самодостаточный харнесс без внешних зависимостей: `swift run -c release bench all`.
// Перцентили считаются собственным кодом в Sources/bench/Harness.swift.
let package = Package(
    name: "swift62-memory-bench",
    platforms: [
        .macOS(.v26)   // InlineArray / Span / strict memory safety на свежем appleOS
    ],
    targets: [
        .executableTarget(
            name: "bench",
            path: "Sources/bench",
            swiftSettings: [
                .unsafeFlags(["-O"], .when(configuration: .release))
            ]
        )
    ]
)
