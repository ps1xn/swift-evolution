// SE-0421: Generalize effect polymorphism for `AsyncSequence` and `AsyncIteratorProtocol`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0421-generalize-async-sequence.md
// Implemented in: Swift 6.0
extension AsyncSequence {
  // 'AsyncThrowingMapSequence' is an implementation detail hidden from callers.
  public func map<Transformed>(
    _ transform: @Sendable @escaping (Element) async throws -> Transformed
  ) -> some AsyncSequence<Transformed, any Error> { ... }
}
