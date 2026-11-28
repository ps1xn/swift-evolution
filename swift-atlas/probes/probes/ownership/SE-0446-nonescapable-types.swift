// SE-0446: Nonescapable Types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0446-non-escapable.md
protocol Scoped: ~Escapable {
  var count: Int { get }
}

extension Span: Scoped {}

func measure<T: Scoped & ~Escapable>(_ value: borrowing T) -> Int {
  value.count
}

func run(_ array: [Int]) -> Int {
  measure(array.span)
}
