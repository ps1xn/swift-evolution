// SE-0520: Discardable result use in Task initializers — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0520-discardableresult-task-initializers.md
enum Boom: Error { case fail }

@diagnose(NoUseUnstructuredThrowingTask, as: ignored)
func launchIgnoredThrowingTask() {
  Task { throw Boom.fail }
}
