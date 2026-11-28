// SE-0420: Inheritance of actor isolation
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0420-inheritance-of-actor-isolation.md
// Implemented in: Swift 6.0
@MainActor func iterate(over stream: AsyncStream<Int>) async {
  var iterator = stream.makeAsyncIterator()
  while let element = await iterator.next() {
    // do something with 'element'
  }
}
