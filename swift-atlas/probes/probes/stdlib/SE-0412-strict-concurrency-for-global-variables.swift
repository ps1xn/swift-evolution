// SE-0412: Strict concurrency for global variables — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0412-strict-concurrency-for-global-variables.md
nonisolated(unsafe) var globalCounter = 0

func incrementGlobal() -> Int {
  globalCounter += 1
  return globalCounter
}
