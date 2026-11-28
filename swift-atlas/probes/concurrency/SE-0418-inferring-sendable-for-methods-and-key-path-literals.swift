// SE-0418: Inferring `Sendable` for methods and key path literals
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0418-inferring-sendable-for-methods.md
// Implemented in: Swift 6.0
struct S {
  func f() { ... }
}

let partial: (() -> Void) = S().f
