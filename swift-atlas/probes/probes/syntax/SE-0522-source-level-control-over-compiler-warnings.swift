// SE-0522: Source-Level Control Over Compiler Warnings — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0522-source-warning-control.md
@available(*, deprecated)
func legacyAPI() {}

@diagnose(DeprecatedDeclaration, as: ignored, reason: "compatibility bridge")
func bridge() {
  legacyAPI()
}
