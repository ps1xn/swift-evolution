// SE-0456: Add `Span`-providing Properties to Standard Library Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0456-stdlib-span-properties.md
func inspectSpans(_ a: [UInt8], _ b: ContiguousArray<Int>, _ c: InlineArray<4, UInt8>) -> Int {
  let s1: Span<UInt8> = a.span
  let r1: RawSpan = s1.bytes
  let s2: Span<Int> = b.span
  let s3: Span<UInt8> = c.span
  return s1.count + r1.byteCount + s2.count + s3.count
}
