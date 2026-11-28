// SE-0465: Standard Library Primitives for Nonescapable Types
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0465-nonescapable-stdlib-primitives.md
// Implemented in: Swift 6.2
func sample(_ span: Span<Int>) {
  let a = Optional.some(span) // OK, explicit case factory
  let b: Optional = span      // OK, implicit optional promotion
  let c = Optional(span)      // OK, explicit initializer invocation
}
