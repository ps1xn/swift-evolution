// SE-0437: Noncopyable Standard Library Primitives — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0437-noncopyable-stdlib-primitives.md
struct UniqueItem: ~Copyable {
  var value: Int
}

func usePrimitives() -> Int {
  var a: UniqueItem? = UniqueItem(value: 1)
  var b: UniqueItem? = UniqueItem(value: 2)
  swap(&a, &b)
  let res: Result<UniqueItem, Never> = .success(UniqueItem(value: 3))
  return MemoryLayout<UniqueItem>.size + (try! res.get().value)
}
