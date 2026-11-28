// SE-0438: Metatype Keypaths
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0438-metatype-keypath.md
// Implemented in: Swift 6.1
struct Bee {
  static let name = "honeybee"
}

let kp = \Bee.Type.name
