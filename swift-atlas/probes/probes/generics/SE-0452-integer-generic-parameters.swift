// SE-0452: Integer Generic Parameters — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0452-integer-generic-parameters.md
struct FixedBuffer<let count: Int, Element> {
  static var capacity: Int { count }
}

func sizeOf<let n: Int, T>(_ buffer: FixedBuffer<n, T>) -> Int {
  n
}

let n = sizeOf(FixedBuffer<8, UInt8>())
