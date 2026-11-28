// SE-0511: SwiftPM Add Target Plugin Command
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0511-swiftpm-add-target-plugin.md
// Implemented in: Swift 6.4
.target(
    name: "MyTarget",
    dependencies: [...],
    plugins: [
        .plugin(name: "OpenAPIGenerator", package: "swift-openapi-generator")
    ]
)
