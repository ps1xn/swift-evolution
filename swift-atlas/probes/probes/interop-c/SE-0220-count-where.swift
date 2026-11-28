// SE-0220: `count(where:)` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0220-count-where.md
func countPositives(_ xs: [Int]) -> Int {
  xs.count(where: { $0 > 0 })
}
