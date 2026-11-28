// SE-0445: Improving `String.Index`'s printed descriptions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0445-string-index-printing.md
func describeIndex(_ s: String) -> String {
  let idx: any CustomDebugStringConvertible = s.startIndex
  return idx.debugDescription
}
