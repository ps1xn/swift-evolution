// SE-0460: Explicit Specialization — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0460-specialized.md
@specialized(where T == Int)
@specialized(where T == Double)
func identity<T>(_ value: T) -> T {
  value
}

let result = identity(42)
