// SE-0420: Inheritance of actor isolation — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0420-inheritance-of-actor-isolation.md
func checkIsolation(_ isolation: isolated (any Actor)? = #isolation) async -> Bool {
  isolation != nil
}

@MainActor func runOnMain() async -> Bool {
  await checkIsolation()
}
