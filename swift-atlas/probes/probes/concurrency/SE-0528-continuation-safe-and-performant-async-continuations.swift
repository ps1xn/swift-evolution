// SE-0528: `Continuation` — Safe and Performant Async Continuations — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0528-noncopyable-continuation.md
enum LoadError: Error { case failed }

func resumeValues() async throws(LoadError) -> Int {
  let a = await withContinuation { (c: consuming Continuation<Int, Never>) in
    c.resume(returning: 1)
  }
  let b = try await withContinuation(throwing: LoadError.self) { c in
    c.resume(returning: 2)
  }
  return a + b
}
