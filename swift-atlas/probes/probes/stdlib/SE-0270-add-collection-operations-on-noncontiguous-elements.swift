// SE-0270: Add Collection Operations on Noncontiguous Elements — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0270-rangeset-and-collection-operations.md
func sumAndMoveEvens() -> Int {
  var numbers = Array(1...10)
  let evens: RangeSet<Int> = numbers.indices(where: { $0.isMultiple(of: 2) })
  let sum = numbers[evens].reduce(0, +)
  _ = numbers.moveSubranges(evens, to: numbers.startIndex)
  return sum
}
