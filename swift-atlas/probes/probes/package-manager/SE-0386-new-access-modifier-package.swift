// SE-0386: New access modifier: `package` — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0386-package-access-modifier.md
package struct Engine {
  package init() {}
  package var status: String { "ok" }
  package func run() -> String { status }
}

let out = Engine().run()
