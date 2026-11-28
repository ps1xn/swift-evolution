// SE-0399: Tuple of value pack expansion
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0399-tuple-of-value-pack-expansion.md
// Implemented in: Swift 5.9
func tuplify<each T>(_ value: repeat each T) -> (repeat each T) {
  return (repeat each value)
}

func example<each T>(_ value: repeat each T) {
  let abstractTuple = tuplify(repeat each value)
  repeat print(each abstractTuple) // okay as of this proposal

  let concreteTuple = (true, "two", 3)
  repeat print(each concreteTuple) // invalid

  let mixedConcreteAndAbstractTuple = (1, repeat each value)
  repeat print(each mixedConcreteAndAbstractTuple) // invalid

  let labeledAbstractTuple = (label: repeat each value)
  repeat print(each labeledAbstractTuple) // invalid
}
