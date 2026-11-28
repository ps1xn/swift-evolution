// SE-0522: Source-Level Control Over Compiler Warnings
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0522-source-warning-control.md
// Implemented in: Swift 6.4
func bridgeToLegacySystem() {
  oldAPI() // error: 'oldAPI()' is deprecated [#Deprecated]
}
