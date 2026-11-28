// SE-0517: UniqueBox — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0517-uniquebox.md
func useUniqueBox() -> Int {
  var box = UniqueBox(10)
  box.value += 5
  let s: Span<Int> = box.span
  _ = s.count
  return box.consume()
}
