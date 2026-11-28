// SE-0481: `weak let` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0481-weak-let.md
final class Target: Sendable {}

final class Holder: Sendable {
  weak let target: Target?
  init(_ target: Target?) {
    self.target = target
  }
}
