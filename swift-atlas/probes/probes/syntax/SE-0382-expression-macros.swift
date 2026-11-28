// SE-0382: Expression Macros — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0382-expression-macros.md
@freestanding(expression)
macro stringify<T>(_ value: T) -> (T, String) = #externalMacro(module: "ProbeMacros", type: "StringifyMacro")
