// SE-0440: DebugDescription Macro
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0440-debug-description-macro.md
// Implemented in: Swift 6.0
struct Organization: CustomDebugStringConvertible {
    var id: String
    var name: String
    var manager: Person
    var members: [Person]
    // ... and more

    var debugDescription: String {
        "#\(id) \(name) (\(manager.name))"
    }
}
