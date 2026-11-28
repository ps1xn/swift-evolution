// SE-0366: `consume` operator to end the lifetime of a variable binding — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0366-move-function.md
func forward(_ x: String) -> Int {
  let y = consume x
  let count = y.count
  _ = consume y
  return count
}
