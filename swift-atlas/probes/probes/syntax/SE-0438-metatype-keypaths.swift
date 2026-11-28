// SE-0438: Metatype Keypaths — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0438-metatype-keypath.md
struct Bee {
  static let name = "honeybee"
}

let kp: KeyPath<Bee.Type, String> = \Bee.Type.name
let beeName = Bee.self[keyPath: kp]
