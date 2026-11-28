// SE-0463: Import Objective-C completion handler parameters as `@Sendable`
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0463-sendable-completion-handlers.md
// Implemented in: Swift 6.2
@preconcurrency
func perform(
  operation: String,
  completionHandler: @Sendable @escaping ((String?, Error?) -> Void)?
)
