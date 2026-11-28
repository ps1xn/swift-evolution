// SE-0525: Safe loading API for `RawSpan` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0525-rawspan-safe-loading-api.md
func loadSafe(_ bytes: [UInt8]) -> UInt32 {
  let raw: RawSpan = bytes.span.bytes
  return raw.load(fromByteOffset: 0, as: UInt32.self)
}

func checkMarker<T: ConvertibleFromBytes & ConvertibleToBytes>(_ x: T) -> T { x }
