// SE-0402: Generalize `conformance` macros as `extension` macros
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0402-extension-macros.md
// Implemented in: Swift 5.9
@attached(conformance)
macro AddEquatable() = #externalMacro(...)

@AddEquatable
struct S {}

// expands to
extension S: Equatable {}
