// SE-0327: On Actors and Initialization — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0327-actor-initializers.md
actor Counter {
  var count: Int
  func click() { count += 1 }
  init(initial: Int) async {
    self.count = initial
    self.click()
  }
}
