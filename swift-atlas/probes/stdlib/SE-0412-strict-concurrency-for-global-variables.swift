// SE-0412: Strict concurrency for global variables
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0412-strict-concurrency-for-global-variables.md
// Implemented in: Swift 5.10
var value = 1

func f() {
  value = 2 // warning: reference to var 'value' is not concurrency-safe because it involves shared mutable state
}
