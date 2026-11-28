// SE-0459: Add `Collection` conformances for `enumerated()` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0459-enumerated-collection.md
func countRandomAccess<C: RandomAccessCollection>(_ c: C) -> Int {
  c.count
}

let n = countRandomAccess(["a", "b", "c"].enumerated())
