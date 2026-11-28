// SE-0453: InlineArray, a fixed-size array — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0453-vector.md
func sumFixed() -> Int {
  var values: InlineArray<4, Int> = [1, 2, 3, 4]
  values[0] = 10
  var total = 0
  for i in values.indices {
    total += values[i]
  }
  return total
}
