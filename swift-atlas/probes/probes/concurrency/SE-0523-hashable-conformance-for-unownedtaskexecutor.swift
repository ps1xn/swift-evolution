// SE-0523: Hashable conformance for `UnownedTaskExecutor` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0523-hashable-unownedtask-executor.md
func indexExecutors(_ exec: UnownedTaskExecutor) -> [UnownedTaskExecutor: Int] {
  let set: Set<UnownedTaskExecutor> = [exec]
  return [exec: set.count]
}
