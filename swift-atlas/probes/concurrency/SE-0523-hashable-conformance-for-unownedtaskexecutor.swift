// SE-0523: Hashable conformance for `UnownedTaskExecutor`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0523-hashable-unownedtask-executor.md
// Implemented in: Swift 6.4
// Today: O(n) linear search
func pickConnection(preferring executor: UnownedTaskExecutor) -> Connection {
    for (e, connection) in executorConnectionList {
        if e == executor { return connection }
    }
    // fallback
    return executorConnectionList.first!.connection
}
