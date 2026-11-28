// SE-0451: Raw identifiers — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0451-escaped-identifiers.md
func `square returns x * x`(_ x: Int) -> Int {
  x * x
}

let res = `square returns x * x`(4)
