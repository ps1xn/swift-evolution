// SE-0504: Task Cancellation Shields — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0504-task-cancellation-shields.md
func runShielded() async -> (Bool, Bool) {
  let a = withTaskCancellationShield { Task.isCancelled }
  let b = await withTaskCancellationShield {
    await Task.yield()
    return Task.isCancelled
  }
  return (a, b)
}
