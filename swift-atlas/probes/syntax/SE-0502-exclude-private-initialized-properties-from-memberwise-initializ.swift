// SE-0502: Exclude private initialized properties from memberwise initializer
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0502-exclude-private-from-memberwise-init.md
// Implemented in: Swift 6.4
struct S {
  var x: Int
  var y: Int
  // Synthesized memberwise init:
  // init(x: Int, y: Int) {
  //   self.x = x
  //   self.y = y
  // }
}

let s = S(x: 1, y: 2)
