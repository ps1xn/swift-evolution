// SE-0543: InlineArray: Hashable — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0543-inline-array-hashable.md
func useHashableInlineArray() -> Bool {
  let a: [2 of Int] = [1, 2]
  let b: [2 of Int] = [1, 2]
  let set: Set<[2 of Int]> = [a, b]
  return a == b && set.count == 1
}
