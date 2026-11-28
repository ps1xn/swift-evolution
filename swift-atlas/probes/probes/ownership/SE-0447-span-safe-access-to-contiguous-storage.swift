// SE-0447: Span: Safe Access to Contiguous Storage — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0447-span-access-shared-contiguous-storage.md
func sumAndBytes(_ array: [Int]) -> Int {
  let span: Span<Int> = array.span
  var total = 0
  for i in span.indices {
    total += span[i]
  }
  let raw: RawSpan = span.bytes
  return total + raw.byteCount
}
