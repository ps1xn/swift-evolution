// SE-0491: Module selectors for name disambiguation — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0491-module-selectors.md
struct Int {}

func makeStdlibInt() -> Swift::Int {
  Swift::Int(42)
}
