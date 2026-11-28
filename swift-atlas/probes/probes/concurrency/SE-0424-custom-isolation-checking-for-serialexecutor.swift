// SE-0424: Custom isolation checking for SerialExecutor — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0424-custom-isolation-checking-for-serialexecutor.md
final class CheckedExecutor: SerialExecutor {
  func enqueue(_ job: consuming ExecutorJob) {}
  func asUnownedSerialExecutor() -> UnownedSerialExecutor {
    UnownedSerialExecutor(ordinary: self)
  }
  func checkIsolated() {}
}

func verify(_ e: CheckedExecutor) {
  e.checkIsolated()
}
