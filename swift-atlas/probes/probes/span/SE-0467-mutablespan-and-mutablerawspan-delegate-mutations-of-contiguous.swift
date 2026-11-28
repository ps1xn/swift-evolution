// SE-0467: MutableSpan and MutableRawSpan: delegate mutations of contiguous memory — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0467-MutableSpan.md
func zeroFirst(_ array: inout [UInt8]) -> Int {
  var ms: MutableSpan<UInt8> = array.mutableSpan
  if ms.count > 0 { ms[0] = 0 }
  var raw: MutableRawSpan = ms.mutableBytes
  return raw.byteCount
}
