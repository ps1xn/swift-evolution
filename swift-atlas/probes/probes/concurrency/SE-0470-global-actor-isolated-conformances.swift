// SE-0470: Global-actor isolated conformances — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0470-isolated-conformances.md
@MainActor
final class Item: @MainActor Equatable {
  var name: String
  init(name: String) { self.name = name }
  static func == (lhs: Item, rhs: Item) -> Bool {
    lhs.name == rhs.name
  }
}

@MainActor
func same(_ a: Item, _ b: Item) -> Bool { a == b }
