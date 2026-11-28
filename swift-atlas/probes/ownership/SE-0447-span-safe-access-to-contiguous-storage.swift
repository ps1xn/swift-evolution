// SE-0447: Span: Safe Access to Contiguous Storage
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0447-span-access-shared-contiguous-storage.md
// Implemented in: Swift 6.2
// SE-0447
func sumSpan(_ span: Span<Int>) -> Int {
  var total = 0
  for value in span { total += value }
  return total
}
