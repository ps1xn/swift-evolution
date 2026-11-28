// SE-0389: Attached Macros
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0389-attached-macros.md
// Implemented in: Swift 5.9
@attached(peer, names: overloaded)
macro AddCompletionHandler(parameterName: String = "completionHandler")
