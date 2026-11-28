// SE-0451: Raw identifiers
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0451-escaped-identifiers.md
// Implemented in: Swift 6.2
@Test("square returns x * x")
func squareIsXTimesX() {
  #expect(square(4) == 4 * 4)
}
