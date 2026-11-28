// SE-0423: Dynamic actor isolation enforcement from non-strict-concurrency contexts — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0423-dynamic-actor-isolation.md
protocol LegacyDelegate {
  func onEvent()
}

@MainActor
final class Controller: @preconcurrency LegacyDelegate {
  func onEvent() {}
}
