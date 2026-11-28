// SE-0477: Default Value in String Interpolations — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0477-default-interpolation-values.md
func describe(_ age: Int?) -> String {
  "age: \(age, default: "unknown")"
}

let text = describe(nil)
