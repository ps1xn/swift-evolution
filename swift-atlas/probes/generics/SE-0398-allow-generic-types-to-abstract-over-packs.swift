// SE-0398: Allow Generic Types to Abstract Over Packs
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0398-variadic-types.md
// Implemented in: Swift 5.9
func zip<each S>(_ seq: repeat each S) -> ??? 
  where repeat each S: Sequence
