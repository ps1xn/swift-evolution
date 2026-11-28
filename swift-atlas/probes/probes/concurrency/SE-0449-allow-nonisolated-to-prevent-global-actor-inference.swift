// SE-0449: Allow `nonisolated` to prevent global actor inference — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0449-nonisolated-for-global-actor-cutoff.md
@MainActor
protocol UIProtocol {}

nonisolated struct PlainModel: UIProtocol {
  func read() -> Int { 1 }
}

func useSync(_ m: PlainModel) -> Int {
  m.read()
}
