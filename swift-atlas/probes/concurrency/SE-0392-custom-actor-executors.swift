// SE-0392: Custom Actor Executors
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0392-custom-actor-executors.md
// Implemented in: Swift 5.9
final class SpecificThreadExecutor: SerialExecutor {
  let someThread: SomeThread // simplified handle to some specific thread
  
  func enqueue(_ job: consuming ExecutorJob) {
    let unownedJob = UnownedExecutorJob(job) // in order to escape it to the run{} closure 
    someThread.run {
      unownedJob.runSynchronously(on: self)
    }
  }

  func asUnownedSerialExecutor() -> UnownedSerialExecutor {
    UnownedSerialExecutor(ordinary: self)
  }
}

extension SpecificThreadExecutor {
  static var sharedUnownedExecutor: UnownedSerialExecutor {
    // ... use some shared configured instance and return it ...
  }
}
