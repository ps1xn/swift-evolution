// SE-0466: Control default actor isolation inference — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0466-control-default-actor-isolation.md
@MainActor
func requireMain() -> Int { 1 }

func implicitlyIsolated() -> Int {
  requireMain()
}
