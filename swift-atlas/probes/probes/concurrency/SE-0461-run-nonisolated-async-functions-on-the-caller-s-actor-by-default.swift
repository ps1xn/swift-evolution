// SE-0461: Run nonisolated async functions on the caller's actor by default — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0461-async-function-isolation.md
class NonSendable {
  nonisolated(nonsending) func stayOnCaller() async {}
  @concurrent static func runOffActor() async {}
}

actor Worker {
  let state = NonSendable()
  func run() async {
    await state.stayOnCaller()
    await NonSendable.runOffActor()
  }
}
