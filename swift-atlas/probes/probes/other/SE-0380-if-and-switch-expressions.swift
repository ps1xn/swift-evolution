// SE-0380: `if` and `switch` expressions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0380-if-switch-expressions.md
func classify(_ n: Int) -> String {
  let sign = if n >= 0 { "pos" } else { "neg" }
  return switch n {
  case 0: "zero"
  default: sign
  }
}
