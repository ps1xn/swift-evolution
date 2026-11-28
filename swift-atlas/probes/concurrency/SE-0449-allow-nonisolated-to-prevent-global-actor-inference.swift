// SE-0449: Allow `nonisolated` to prevent global actor inference
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0449-nonisolated-for-global-actor-cutoff.md
// Implemented in: Swift 6.1
@MainActor
protocol GloballyIsolated {}

struct S: GloballyIsolated {} // implicitly globally-isolated
