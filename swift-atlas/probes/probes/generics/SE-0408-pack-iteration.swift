// SE-0408: Pack Iteration — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0408-pack-iteration.md
func tuplesEqual<each Element: Equatable>(
  _ lhs: (repeat each Element),
  _ rhs: (repeat each Element)
) -> Bool {
  for (l, r) in repeat (each lhs, each rhs) {
    if l != r { return false }
  }
  return true
}

let same = tuplesEqual((1, "a"), (1, "a"))
