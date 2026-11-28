// SE-0407: Member Macro Conformances — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0407-member-macro-conformances.md
@attached(member, conformances: Equatable, names: named(==))
@attached(extension, conformances: Equatable)
macro CustomEquatable() = #externalMacro(module: "ProbeMacros", type: "CustomEquatableMacro")
