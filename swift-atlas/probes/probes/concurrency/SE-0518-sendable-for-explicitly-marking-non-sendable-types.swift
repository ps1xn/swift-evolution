// SE-0518: `~Sendable` for explicitly marking non-`Sendable` types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0518-tilde-sendable.md
struct LocalOnly: ~Sendable {
  var value: Int
}

class Base: ~Sendable {}
final class SafeChild: Base, @unchecked Sendable {}

func takeSendable<T: Sendable>(_: T) {}
let _ = takeSendable(SafeChild())
