// SE-0402: Generalize `conformance` macros as `extension` macros — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0402-extension-macros.md
protocol Tagged {
  var tag: String { get }
}

@attached(extension, conformances: Tagged, names: named(tag))
macro AddTagged() = #externalMacro(module: "ProbeMacros", type: "AddTaggedMacro")
