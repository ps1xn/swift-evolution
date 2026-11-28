// SE-0398: Allow Generic Types to Abstract Over Packs — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0398-variadic-types.md
struct PackBox<each T> {
  let values: (repeat each T)
  init(_ values: repeat each T) {
    self.values = (repeat each values)
  }
}

let box = PackBox(1, "two", 3.0)
