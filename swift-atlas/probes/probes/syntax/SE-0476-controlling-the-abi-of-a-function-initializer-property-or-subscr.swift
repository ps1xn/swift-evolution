// SE-0476: Controlling the ABI of a function, initializer, property, or subscript — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0476-abi-attr.md
@abi(func legacyCompute(_ x: Int) -> Int)
func modernCompute(_ x: Int) -> Int {
  x + 1
}

let val = modernCompute(41)
