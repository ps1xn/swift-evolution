// SE-0418: Inferring `Sendable` for methods and key path literals — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0418-inferring-sendable-for-methods.md
struct User: Sendable {
  var name: String
  func greet() -> String { name }
}

let partial: @Sendable () -> String = User(name: "Ada").greet
let kp: KeyPath<User, String> & Sendable = \User.name
