// SE-0440: DebugDescription Macro — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0440-debug-description-macro.md
@DebugDescription
struct Team: CustomDebugStringConvertible {
  var name: String
  var wins: Int
  var debugDescription: String {
    "\(name): \(wins)"
  }
}
