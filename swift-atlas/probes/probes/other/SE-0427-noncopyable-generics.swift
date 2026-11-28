// SE-0427: Noncopyable Generics — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0427-noncopyable-generics.md
struct Token: ~Copyable {
  var id: Int
}

struct Wrapper<Value: ~Copyable>: ~Copyable {
  var value: Value
}

func readID(_ w: borrowing Wrapper<Token>) -> Int {
  w.value.id
}
