// SE-0424: Custom isolation checking for SerialExecutor
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0424-custom-isolation-checking-for-serialexecutor.md
// Implemented in: Swift 6.0
import Dispatch

actor Caplin {
  let queue: DispatchSerialQueue = .init(label: "CoolQueue")

  var num: Int // actor isolated state

  // use the queue as this actor's `SerialExecutor`
  nonisolated var unownedExecutor: UnownedSerialExecutor {
    queue.asUnownedSerialExecutor()
  }
  
  nonisolated func connect() {
    queue.async {
      // guaranteed to execute on `queue`
      // which is the same as self's serial executor
      self.queue.assertIsolated() // CRASH: Incorrect actor executor assumption
      self.assumeIsolated { caplin in // CRASH: Incorrect actor executor assumption
        caplin.num += 1
      }
    }
  }
}
