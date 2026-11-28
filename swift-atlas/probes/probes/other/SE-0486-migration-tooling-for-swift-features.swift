// SE-0486: Migration tooling for Swift features — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0486-adoption-tooling-for-swift-features.md
import Synchronization

public func makeCounter() -> Atomic<Int> {
  Atomic(0)
}
