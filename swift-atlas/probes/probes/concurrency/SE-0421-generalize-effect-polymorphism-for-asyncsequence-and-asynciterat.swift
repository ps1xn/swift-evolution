// SE-0421: Generalize effect polymorphism for `AsyncSequence` and `AsyncIteratorProtocol` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0421-generalize-async-sequence.md
func sumNonThrowing<S: AsyncSequence<Int, Never>>(_ stream: S) async -> Int {
  var total = 0
  for await item in stream {
    total += item
  }
  return total
}
