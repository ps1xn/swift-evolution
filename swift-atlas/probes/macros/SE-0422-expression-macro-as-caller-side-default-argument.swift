// SE-0422: Expression macro as caller-side default argument
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0422-caller-side-default-argument-macro-expression.md
// Implemented in: Swift 6.0
public struct MakeLabeledPrinterMacro: ExpressionMacro {
    public static func expansion(
        of node: some FreestandingMacroExpansionSyntax,
        in context: some MacroExpansionContext
    ) throws -> ExprSyntax {
        return "{ value in print(\"\\(#fileID):\\(#line): \\(value)\") }"
    }
}

public macro LabeledPrinter<T>() -> (T) -> Void
= #externalMacro(module: ..., type: "MakeLabeledPrinterMacro")

public func greet<T>(
    _ thing: T,
    print: (T) -> Void = #LabeledPrinter
//                error: ^ non-built-in macro cannot be used as default argument
) {
    print("Hello, \(thing)")
}
