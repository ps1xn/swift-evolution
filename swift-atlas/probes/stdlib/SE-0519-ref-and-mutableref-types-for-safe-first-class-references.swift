// SE-0519: `Ref` and `MutableRef` types for safe, first-class references
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0519-ref-mutableref-types.md
// Implemented in: Swift 6.4
public struct Ref<Value: ~Copyable>: Copyable & ~Escapable {
  @_lifetime(borrow target)
  public init(_ target: borrowing Value)

  public var value: Value { borrow }
}
