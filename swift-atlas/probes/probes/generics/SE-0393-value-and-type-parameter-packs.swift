// SE-0393: Value and Type Parameter Packs — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0393-parameter-packs.md
func wrapAll<each T>(_ values: repeat each T) -> (repeat [each T]) {
  (repeat [each values])
}

let wrapped = wrapAll(1, "a", true)
