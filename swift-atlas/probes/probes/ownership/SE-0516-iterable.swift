// SE-0516: `Iterable` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0516-borrowing-sequence.md
func countElements<S: Iterable & ~Copyable & ~Escapable>(_ seq: borrowing S) -> Int
where S.Element: ~Copyable, S.Failure == Never {
  var total = 0
  for _ in seq {
    total += 1
  }
  return total
}

func useWithSpan(_ a: [Int]) -> Int {
  countElements(a.span)
}
