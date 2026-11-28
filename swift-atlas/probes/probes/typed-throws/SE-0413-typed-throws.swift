// SE-0413: Typed throws — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0413-typed-throws.md
enum ParseError: Error {
  case empty
}

func parse(_ text: String) throws(ParseError) -> Int {
  if text.isEmpty { throw .empty }
  return text.count
}

func run() -> Int {
  do {
    return try parse("ok")
  } catch {
    switch error { case .empty: return 0 }
  }
}
