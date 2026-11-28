// SE-0364: Warning for Retroactive Conformances of External Types
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0364-retroactive-conformance-warning.md
// Implemented in: Swift 6.0
// Not a great implementation, but I suppose it could be useful.
extension Date: Identifiable {
    public var id: TimeInterval { timeIntervalSince1970 }
}
