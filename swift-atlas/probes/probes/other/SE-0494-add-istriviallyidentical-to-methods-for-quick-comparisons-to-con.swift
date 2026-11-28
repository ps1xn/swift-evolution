// SE-0494: Add `isTriviallyIdentical(to:)` Methods for Quick Comparisons to Concrete Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0494-add-is-identical-methods.md
func fastCompare(_ a: [Int], _ b: [Int], _ s1: String, _ s2: String) -> Bool {
  a.isTriviallyIdentical(to: b) && s1.isTriviallyIdentical(to: s2) && a.span.isTriviallyIdentical(to: b.span)
}
