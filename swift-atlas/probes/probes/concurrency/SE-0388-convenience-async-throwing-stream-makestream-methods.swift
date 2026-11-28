// SE-0388: Convenience Async[Throwing]Stream.makeStream methods — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0388-async-stream-factory.md
func makeStreams() {
  let (s1, c1) = AsyncStream.makeStream(of: Int.self)
  c1.yield(1)
  c1.finish()
  let (s2, c2) = AsyncThrowingStream.makeStream(of: Int.self)
  c2.finish()
  _ = (s1, s2)
}
