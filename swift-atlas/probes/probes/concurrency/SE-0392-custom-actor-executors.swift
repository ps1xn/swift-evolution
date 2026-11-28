// SE-0392: Custom Actor Executors — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0392-custom-actor-executors.md
final class CustomSerialExecutor: SerialExecutor {
  func enqueue(_ job: consuming ExecutorJob) {
    let unowned = UnownedJob(job)
    unowned.runSynchronously(on: asUnownedSerialExecutor())
  }
  func asUnownedSerialExecutor() -> UnownedSerialExecutor {
    UnownedSerialExecutor(ordinary: self)
  }
}

actor Worker {
  let exec = CustomSerialExecutor()
  nonisolated var unownedExecutor: UnownedSerialExecutor {
    exec.asUnownedSerialExecutor()
  }
}
