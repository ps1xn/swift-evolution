// SE-0530: Async Result Support
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0530-async-result-support.md
// Implemented in: Swift 6.4
let result = await Result {
  try await asyncWork()
}
