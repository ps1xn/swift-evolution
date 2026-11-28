// SE-0524: Add `withTemporaryAllocation` using `Output(Raw)Span` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0524-span-temporary-allocation.md
func useTemp() -> Int {
  let typed = withTemporaryAllocation(of: Int.self, capacity: 4) { (out: inout OutputSpan<Int>) -> Int in
    out.append(1)
    return out.count
  }
  let raw = withTemporaryAllocation(byteCount: 16, alignment: 8) { (out: inout OutputRawSpan) -> Int in
    out.append(UInt8(7), as: UInt8.self)
    return out.byteCount
  }
  return typed + raw
}
