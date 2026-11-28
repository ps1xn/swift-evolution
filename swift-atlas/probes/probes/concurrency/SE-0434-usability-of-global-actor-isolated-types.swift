// SE-0434: Usability of global-actor-isolated types — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0434-global-actor-isolated-types-usability.md
@MainActor
struct Model {
  var id: Int = 0
}

extension Model: Equatable {
  nonisolated static func == (lhs: Model, rhs: Model) -> Bool {
    lhs.id == rhs.id
  }
}
