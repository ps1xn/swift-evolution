// SE-0489: Improve `EncodingError` and `DecodingError`'s printed descriptions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0489-codable-error-printing.md
func debugErrors(_ enc: EncodingError, _ dec: DecodingError) -> (String, String) {
  let a: any CustomDebugStringConvertible = enc
  let b: any CustomDebugStringConvertible = dec
  return (a.debugDescription, b.debugDescription)
}
