// SE-0410: Low-Level Atomic Operations — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0410-atomics.md
import Synchronization

func bumpCounter() -> Int {
  let counter = Atomic<Int>(0)
  counter.wrappingAdd(1, ordering: .relaxed)
  return counter.load(ordering: .acquiring)
}
