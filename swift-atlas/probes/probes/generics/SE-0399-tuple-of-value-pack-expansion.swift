// SE-0399: Tuple of value pack expansion — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0399-tuple-of-value-pack-expansion.md
func optionalize<each T>(_ tuple: (repeat each T)) -> (repeat (each T)?) {
  (repeat each tuple)
}

let expanded = optionalize((1, "a", true))
