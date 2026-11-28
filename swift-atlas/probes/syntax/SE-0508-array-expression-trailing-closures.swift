// SE-0508: Array expression trailing closures
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0508-array-expression-trailing-closures.md
// Implemented in: Swift 6.4
extension Array {
    init(@ArrayBuilder build: () -> [Element]) {
        self = build()
    }
}
