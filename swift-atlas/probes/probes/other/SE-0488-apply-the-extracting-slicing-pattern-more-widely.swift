// SE-0488: Apply the extracting() slicing pattern more widely — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0488-extracting.md
func sliceSpans(_ array: [UInt8]) -> Int {
  let s = array.span.extracting(first: 2)
  let r = s.bytes.extracting(droppingFirst: 1)
  return s.count + r.byteCount
}
