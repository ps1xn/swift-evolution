// SE-0377: `borrowing` and `consuming` parameter ownership modifiers — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0377-parameter-ownership-modifiers.md
func combine(_ a: borrowing String, _ b: consuming String) -> String {
  let dup = copy a
  return dup + b
}

let s = combine("hi ", "there")
