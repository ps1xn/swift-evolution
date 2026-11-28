// SE-0463: Import Objective-C completion handler parameters as `@Sendable` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0463-sendable-completion-handlers.md
#if !hasFeature(SendableCompletionHandlers)
#error("SendableCompletionHandlers feature not enabled")
#endif

let sendableCompletionHandlersEnabled = true
