// SE-0413: Typed throws
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0413-typed-throws.md
// Implemented in: Swift 6.0
// SE-0413
enum ProbeError: Error {}
func typedFailure() throws(ProbeError) -> Int { 1 }
func callTyped() throws(ProbeError) -> Int { try typedFailure() }
