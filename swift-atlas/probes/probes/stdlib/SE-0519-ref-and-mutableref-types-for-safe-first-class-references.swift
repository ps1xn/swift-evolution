// SE-0519: `Ref` and `MutableRef` types for safe, first-class references — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0519-ref-mutableref-types.md
func updateRef(_ dict: inout [String: Int], _ key: String) -> Int {
  var entry = MutableRef(&dict[key, default: 0])
  entry.value += 1
  let ro = Ref(entry.value)
  return ro.value
}
