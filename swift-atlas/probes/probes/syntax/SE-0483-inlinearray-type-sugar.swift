// SE-0483: `InlineArray` Type Sugar — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0483-inline-array-sugar.md
func useSugar() -> Int {
  var fixed: [4 of Int] = .init(repeating: 1)
  fixed[2] = 5
  let grid: [2 of [2 of Int]] = [[1, 2], [3, 4]]
  return fixed[2] + grid[1][0]
}
