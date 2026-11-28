// SE-0371: Isolated synchronous deinit — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0371-isolated-synchronous-deinit.md
class NonSendableState {
  var count = 0
}

@MainActor
class ResourceOwner {
  let state = NonSendableState()
  isolated deinit {
    state.count += 1
  }
}
