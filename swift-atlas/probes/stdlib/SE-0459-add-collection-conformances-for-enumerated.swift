// SE-0459: Add `Collection` conformances for `enumerated()`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0459-enumerated-collection.md
// Implemented in: Swift 6.2
@available(SwiftStdlib 6.1, *)
extension EnumeratedSequence: Collection where Base: Collection {
  // ...
}

@available(SwiftStdlib 6.1, *)
extension EnumeratedSequence: BidirectionalCollection
  where Base: BidirectionalCollection
{
  // ...
}

@available(SwiftStdlib 6.1, *)
extension EnumeratedSequence: RandomAccessCollection
  where Base: RandomAccessCollection {}
