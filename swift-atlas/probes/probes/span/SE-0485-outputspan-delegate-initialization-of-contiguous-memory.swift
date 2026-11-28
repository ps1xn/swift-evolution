// SE-0485: OutputSpan: delegate initialization of contiguous memory — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0485-outputspan.md
func buildArray() -> [Int] {
  Array(capacity: 4) { (out: inout OutputSpan<Int>) in
    out.append(10)
    out.append(20)
  }
}
