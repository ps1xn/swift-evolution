// SE-0468: `Hashable` conformance for `Async(Throwing)Stream.Continuation` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0468-async-stream-continuation-hashable-conformance.md
func storeContinuations() -> Int {
  let (_, c1) = AsyncStream.makeStream(of: Int.self)
  let (_, c2) = AsyncThrowingStream.makeStream(of: Int.self)
  let s1: Set<AsyncStream<Int>.Continuation> = [c1]
  let s2: Set<AsyncThrowingStream<Int, any Error>.Continuation> = [c2]
  return s1.count + s2.count
}
