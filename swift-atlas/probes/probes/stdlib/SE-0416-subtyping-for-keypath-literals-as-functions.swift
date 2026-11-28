// SE-0416: Subtyping for keypath literals as functions — https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0416-keypath-function-subtyping.md
class Base {
  var derived: Derived { Derived() }
}
class Derived: Base {}

let f: (String) -> Int? = \.count
let g: (Derived) -> Base = \Base.derived
