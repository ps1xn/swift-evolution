// SE-0442: Allow TaskGroup's ChildTaskResult Type To Be Inferred — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0442-allow-taskgroup-childtaskresult-type-to-be-inferred.md
func sumTasks(_ ids: [Int]) async -> Int {
  await withTaskGroup { group in
    for id in ids {
      group.addTask { id * 2 }
    }
    var total = 0
    for await value in group { total += value }
    return total
  }
}
