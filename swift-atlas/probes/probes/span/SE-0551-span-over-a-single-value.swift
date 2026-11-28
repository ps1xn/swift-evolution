// SE-0551: `Span` over a single value — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0551-span-of-one.md
func singleValueSpans(_ value: Int, _ mutable: inout UInt64) -> Int {
  let s = Span(ofOne: value)
  var ms = MutableSpan(ofOne: &mutable)
  return s.count + ms.count
}
