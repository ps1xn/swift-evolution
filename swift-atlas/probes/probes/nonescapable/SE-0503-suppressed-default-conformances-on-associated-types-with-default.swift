// SE-0503: Suppressed Default Conformances on Associated Types With Defaults — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0503-suppressed-associated-types.md
struct DefaultAlloc: ~Copyable {}

protocol BufferProto: ~Copyable {
  associatedtype Element: ~Copyable
  associatedtype Alloc: ~Copyable = DefaultAlloc
  init(alloc: consuming Alloc)
}

struct IntBuffer: BufferProto, ~Copyable {
  typealias Element = Int
  init(alloc: consuming DefaultAlloc) {}
}
