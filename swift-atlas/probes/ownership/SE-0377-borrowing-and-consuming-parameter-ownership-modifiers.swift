// SE-0377: `borrowing` and `consuming` parameter ownership modifiers
// Source: https://github.com/swiftlang/swift-evolution/blob/58a97fabc7233f58af6b8a1e8d3d5a25fb4f7060/proposals/0377-parameter-ownership-modifiers.md
// Implemented in: Swift 5.9
func foo(_: borrowing Foo)
func foo(_: consuming Foo)
func foo(_: inout Foo)
