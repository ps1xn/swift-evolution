// SE-0469: Task Naming — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0469-task-names.md
func launchNamed() async -> String? {
  let t = Task(name: "fetch-users") { Task.name }
  _ = Task.detached(name: "background") { 1 }
  await withTaskGroup { group in
    group.addTask(name: "child") { 2 }
  }
  return await t.value
}
