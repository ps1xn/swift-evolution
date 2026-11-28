// SE-0422: Expression macro as caller-side default argument — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0422-caller-side-default-argument-macro-expression.md
@freestanding(expression)
macro callerLine() -> Int = #externalMacro(module: "ProbeMacros", type: "CallerLineMacro")

func logLine(_ line: Int = #callerLine) -> Int {
  line
}
