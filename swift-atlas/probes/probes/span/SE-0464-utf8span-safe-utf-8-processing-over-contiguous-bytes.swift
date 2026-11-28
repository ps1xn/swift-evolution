// SE-0464: UTF8Span: Safe UTF-8 Processing Over Contiguous Bytes — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0464-utf8span-safe-utf-8-processing.md
func countASCII(_ bytes: [UInt8]) throws -> Int {
  let utf8 = try UTF8Span(validating: bytes.span)
  return utf8.count
}
