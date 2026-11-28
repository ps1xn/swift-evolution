// SE-0493: Support `async` calls in `defer` bodies — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0493-defer-async.md
func teardown() async {}
func work() async {}

func runWithAsyncDefer() async {
  defer { await teardown() }
  await work()
}
