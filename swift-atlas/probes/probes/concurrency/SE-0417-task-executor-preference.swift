// SE-0417: Task Executor Preference — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0417-task-executor-preference.md
final class CustomTaskExecutor: TaskExecutor {
  func enqueue(_ job: consuming ExecutorJob) {
    UnownedJob(job).runSynchronously(on: asUnownedTaskExecutor())
  }
  func asUnownedTaskExecutor() -> UnownedTaskExecutor {
    UnownedTaskExecutor(ordinary: self)
  }
}

func launch(on exec: CustomTaskExecutor) {
  _ = Task(executorPreference: exec) { 1 }
}
