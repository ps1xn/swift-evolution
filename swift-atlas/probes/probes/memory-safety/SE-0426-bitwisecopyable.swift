// SE-0426: BitwiseCopyable — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0426-bitwise-copyable.md
struct Point: BitwiseCopyable {
  var x: Int32
  var y: Int32
}

func duplicate<T: BitwiseCopyable>(_ value: T) -> (T, T) {
  (value, value)
}

let pair = duplicate(Point(x: 1, y: 2))
