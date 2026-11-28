// SE-0496: `@inline(always)` attribute — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0496-inline-always.md
@inline(always)
func addOne(_ x: Int) -> Int {
  x + 1
}

let y = addOne(41)
