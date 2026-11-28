// SE-0521: Improved Syntax for Optionals of Opaque and Existential Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0521-improved-optional-opaque-and-any.md
protocol Item {}
struct Thing: Item {}

func makeOpaque(_ flag: Bool) -> some Item? {
  flag ? Thing() : nil
}

func acceptExistential(_ x: any Item?) -> any Item? {
  x
}
