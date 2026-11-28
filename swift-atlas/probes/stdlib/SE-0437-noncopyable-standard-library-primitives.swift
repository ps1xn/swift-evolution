// SE-0437: Noncopyable Standard Library Primitives
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0437-noncopyable-stdlib-primitives.md
// Implemented in: Swift 6.0
struct Foo: ~Copyable {
  var value: Int
  mutating func increment() { value += 1 }
}
