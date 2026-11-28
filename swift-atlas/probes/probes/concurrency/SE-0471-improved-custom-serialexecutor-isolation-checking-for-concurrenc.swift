// SE-0471: Improved Custom SerialExecutor isolation checking for Concurrency Runtime — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0471-SerialExecutor-isIsolated.md
final class InspectableExecutor: SerialExecutor {
  func enqueue(_ job: consuming ExecutorJob) {}
  func asUnownedSerialExecutor() -> UnownedSerialExecutor {
    UnownedSerialExecutor(ordinary: self)
  }
  func isIsolatingCurrentContext() -> Bool? {
    true
  }
}

func probe(_ exec: any SerialExecutor) -> Bool? {
  exec.isIsolatingCurrentContext()
}
