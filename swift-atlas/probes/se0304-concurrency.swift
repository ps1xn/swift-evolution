// SE-0304
func probeTasks() async throws {
  await withTaskGroup(of: Int.self) { group in
    group.addTask { 1 }
    _ = await group.next()
  }
}
