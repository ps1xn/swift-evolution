// SE-0429: Partial consumption of noncopyable values
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0429-partial-consumption.md
// Implemented in: Swift 6.0
struct Unique : ~Copyable {...}
struct Pair : ~Copyable {
  let first: Unique
  let second: Unique
}
