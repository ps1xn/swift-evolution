// SE-0397: Freestanding Declaration Macros — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0397-freestanding-declaration-macros.md
@freestanding(declaration, names: named(Generated))
macro makeDecl(_ name: String) = #externalMacro(module: "ProbeMacros", type: "MakeDeclMacro")
