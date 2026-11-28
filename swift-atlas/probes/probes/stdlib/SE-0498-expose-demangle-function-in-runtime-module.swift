// SE-0498: Expose demangle function in Runtime module — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0498-runtime-demangle.md
import Runtime

func demangleSymbol(_ name: String) throws(DemanglingError) -> String {
  try demangle(name)
}
