// SE-0433: Synchronous Mutual Exclusion Lock — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0433-mutex.md
import Synchronization

final class Store: Sendable {
  let lock = Mutex<[String: Int]>([:])
  func put(_ key: String, _ value: Int) {
    lock.withLock { $0[key] = value }
  }
}
