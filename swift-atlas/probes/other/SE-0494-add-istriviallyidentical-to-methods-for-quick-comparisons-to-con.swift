// SE-0494: Add `isTriviallyIdentical(to:)` Methods for Quick Comparisons to Concrete Types
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0494-add-is-identical-methods.md
// Implemented in: Swift 6.4
func result(for input: [Int]) -> [Int] {
  print("computing new result")
  return input.filter {
    $0 % 2 == 0
  }
}
