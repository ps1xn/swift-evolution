// SE-0432: Borrowing and consuming pattern matching for noncopyable types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0432-noncopyable-switch.md
struct Payload: ~Copyable {
  var value: Int
}

enum Envelope: ~Copyable {
  case item(Payload)
  case empty
}

func inspect(_ env: borrowing Envelope) -> Int {
  switch env {
  case .item(let p): return p.value
  case .empty: return 0
  }
}
