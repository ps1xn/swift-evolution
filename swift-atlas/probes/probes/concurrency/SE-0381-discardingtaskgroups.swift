// SE-0381: DiscardingTaskGroups — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0381-task-group-discard-results.md
func runDiscarding() async throws {
  await withDiscardingTaskGroup { group in
    group.addTask {}
  }
  try await withThrowingDiscardingTaskGroup { group in
    group.addTask {}
  }
}
