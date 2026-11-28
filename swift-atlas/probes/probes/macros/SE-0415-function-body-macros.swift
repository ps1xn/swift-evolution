// SE-0415: Function Body Macros — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0415-function-body-macros.md
@attached(body)
macro Logged() = #externalMacro(module: "ProbeMacros", type: "LoggedMacro")
