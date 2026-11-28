// SE-0405: String Initializers with Encoding Validation — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0405-string-validating-initializers.md
func decodeUTF8(_ bytes: [UInt8], _ cstr: UnsafePointer<CChar>) -> (String?, String?) {
  let a = String(validating: bytes, as: UTF8.self)
  let b = String(validatingCString: cstr)
  return (a, b)
}
